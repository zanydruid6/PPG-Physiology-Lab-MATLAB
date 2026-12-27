% Main script to run PPG analysis

% 1. Load Data
load('your_data.mat'); % Replace with your data file

% 2. Run PPG Analysis
if exist('ecg_signal', 'var')
    [AI, AGI, RI, SI, PAT, fiducial_points] = analyze_ppg(ppg_signal, Fs, ecg_signal);
else
    [AI, AGI, RI, SI, PAT, fiducial_points] = analyze_ppg(ppg_signal, Fs, ppg_signal*0); % Dummy ECG
end

% 3. Display Results
disp('PPG Analysis Results:');
disp(['  Augmentation Index (AI): ' num2str(AI)]);
disp(['  Aging Index (AGI): ' num2str(AGI)]);
disp(['  Reflection Index (RI): ' num2str(RI)]);
disp(['  Stiffness Index (SI): ' num2str(SI)]);
disp(['  Pulse Arrival Time (PAT): ' num2str(PAT)]);

% 4. Display Fiducial Points
disp('Fiducial Points:');
disp(fiducial_points);

% 5. Plotting (Optional)
time_ppg = (0:length(ppg_signal)-1) / Fs;
time_apg = (0:length(apg_signal)-1) / Fs;

figure;

subplot(2, 1, 1);
plot(time_ppg, ppg_signal);
title('PPG Signal with Key Points');
xlabel('Time (s)');
ylabel('Amplitude');
hold on;
plot(time_ppg(ppg_peak_locs), ppg_signal(ppg_peak_locs), 'ro', 'DisplayName', 'Systolic Peak');
plot(time_ppg(notch_locs), ppg_signal(notch_locs), 'ko', 'DisplayName', 'Dicrotic Notch');
hold off;
legend;

subplot(2, 1, 2);
plot(time_apg, apg_signal);
title('APG Signal with a and b');
xlabel('Time (s)');
ylabel('Amplitude');
hold on;
if ~isempty(apg_peak_locs) && ~isempty(apg_trough_locs)
  plot(time_apg(apg_peak_locs(1)), apg_signal(apg_peak_locs(1)), 'mo', 'DisplayName', 'APG a');
  plot(time_apg(apg_trough_locs(1)), apg_signal(apg_trough_locs(1)), 'co', 'DisplayName', 'APG b');
end
hold off;
legend;