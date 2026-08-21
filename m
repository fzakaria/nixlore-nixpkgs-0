From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speedtest-tracker: scheduled tests are not shown in UI
Date: Fri, 21 Aug 2026 06:48:42 +0000
Message-ID: <528418.c5366202862@nixpkgs.nixlore.dev>
In-Reply-To: <528418@nixpkgs.nixlore.dev>
References: <528418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528418#issuecomment-5366202862
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried 2 configs:
```nix
services.speedtest-tracker = {
      enable = true;
      enableNginx = true;
      virtualHost = "https://example.com";
      settings = {
        APP_KEY_FILE = "${config.age.secrets.speedtest-app-key.path}";
      };
    };
```
together with:
```nix
timers.speedtest-tracker-scheduler.timerConfig = lib.mkForce {
    RandomizedDelaySec = "10min";
    OnCalendar = [
      "*-*-* *:25"
      "*-*-* *:55"
    ];
    Persistent = true;
  };
```
Result:
speedtest-tracker-scheduler:
```log
Aug 21 08:02:05 host systemd[1]: Starting Speedtest Tracker scheduler...
Aug 21 08:02:07 host 66g6c2lryqpkm8qfpri3zff7da5dbixw-speedtest-tracker-schedule-run.sh[2286]:   2026-08-21 06:02:07 Running [Callback] ......................... 3.62ms DONE
Aug 21 08:02:07 host systemd[1]: speedtest-tracker-scheduler.service: Deactivated successfully.
Aug 21 08:02:07 host systemd[1]: Finished Speedtest Tracker scheduler.
Aug 21 08:02:07 host systemd[1]: speedtest-tracker-scheduler.service: Consumed 628ms CPU time over 1.192s wall clock time, 63.8M memory peak, 5.6M memory swap peak, 209.2M read from disk, 12.3M written to disk.
```
speedtest-tracker-queue-worker: `Aug 21 07:58:18 host systemd[1]: Started Speedtest Tracker queue worker.`
speedtest-tracker-setup:
```log
Aug 21 07:58:12 host systemd[1]: Starting speedtest-tracker-setup.service...
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:    INFO  Discovering packages.
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   anourvalar/eloquent-serialize ......................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   blade-ui-kit/blade-heroicons .......................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   blade-ui-kit/blade-icons .............................................. DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   codewithdennis/filament-simple-alert .................................. DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/actions ...................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/filament ..................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/forms ........................................................ DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/infolists .................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/notifications ................................................ DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/query-builder ................................................ DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/schemas ...................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/spatie-laravel-settings-plugin ............................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/support ...................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/tables ....................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   filament/widgets ...................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   kirschbaum-development/eloquent-power-joins ........................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   laravel-notification-channels/telegram ................................ DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   laravel/sanctum ....................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   livewire/livewire ..................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   lorisleiva/laravel-actions ............................................ DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   lorisleiva/lody ....................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   nesbot/carbon ......................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   nunomaduro/termwind ................................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   ryangjchandler/blade-capture-directive ................................ DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   secondnetwork/blade-tabler-icons ...................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   spatie/laravel-json-api-paginate ...................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   spatie/laravel-query-builder .......................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   spatie/laravel-settings ............................................... DONE
Aug 21 07:58:13 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[323]:   spatie/laravel-webhook-server ......................................... DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:    INFO  Preparing database.
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   Creating migration table ...................................... 24.24ms DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:    INFO  Running migrations.
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2014_10_12_000000_create_users_table ......................... 275.23ms DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2014_10_12_100000_create_password_resets_table ................ 29.89ms DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2019_08_19_000000_create_failed_jobs_table .................... 30.41ms DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2019_12_14_000001_create_personal_access_tokens_table ......... 44.70ms DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_08_18_015337_create_jobs_table ........................... 34.28ms DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_08_31_202106_create_results_table ........................ 15.23ms DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_10_20_211143_create_sessions_table ....................... 44.58ms DONE
Aug 21 07:58:14 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_10_21_104903_create_settings_table ....................... 29.28ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_10_21_130121_create_influxdb_settings .................... 71.62ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_10_24_152031_create_notifications_table .................. 33.62ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_10_24_153150_create_database_notifications_settings ...... 38.93ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_10_24_153411_create_thresholds_settings .................. 59.77ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_11_11_134355_create_mail_notification_settings ........... 51.91ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2022_12_22_125055_create_telegram_notification_settings ....... 71.70ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2023_01_05_205157_create_cache_table .......................... 33.33ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2023_03_06_002044_add_verify_ssl_to_influx_db_settings ........ 12.89ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2023_05_07_000000_rename_password_resets_table ................ 13.61ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2023_09_11_144858_create_webhook_notification_settings ........ 48.68ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_07_173217_add_telegram_disable_notification_to_notification_settings  12.20ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_18_000050_update_locked_default_on_settings_table ..... 85.82ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_19_134641_create_job_batches_table .................... 17.43ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_19_134706_create_imports_table ........................ 15.63ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_19_134707_create_exports_table ........................ 17.60ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_19_134708_create_failed_import_rows_table ............. 15.24ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_22_144620_create_healthcheck_notification_settings .... 50.06ms DONE
Aug 21 07:58:15 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_22_144650_create_discord_notification_settings ........ 85.85ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_22_144650_create_ntfy_notification_settings ........... 61.56ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_22_144650_create_slack_notification_settings .......... 48.06ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_22_144654_create_gotify_notification_settings ......... 48.10ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_02_22_144680_create_pushover_notification_settings ....... 53.71ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_09_11_094357_rename_influxdb_settings ................... 149.79ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_11_22_235011_add_benchmarks_to_results_table ............. 11.55ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_11_23_021744_add_healthy_to_results_table ................ 11.54ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2024_12_31_164343_create_apprise_notification ................. 72.32ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2025_05_19_160458_reset_existing_api_token_abilities ........... 1.21ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2025_07_31_225208_add_bytes_to_results_table .................. 23.84ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2025_11_24_151719_add_dispatched_by_to_results_table .......... 64.27ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[335]:   2025_11_25_191005_create_prometheus_settings .................. 24.83ms DONE
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:    INFO  Clearing cached bootstrap files.
Aug 21 07:58:16 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   config ......................................................... 0.98ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   cache ......................................................... 15.16ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   compiled ....................................................... 0.89ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   events ......................................................... 0.54ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   routes ......................................................... 0.54ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   views .......................................................... 8.49ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   blade-icons .................................................... 0.58ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   filament ....................................................... 1.93ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[343]:   laravel-settings ............................................... 0.16ms DONE
Aug 21 07:58:17 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[346]:    INFO  Blade templates cached successfully.
Aug 21 07:58:18 host 4qrcv38wshl8000f5bmzgqqpybvq30nm-speedtest-tracker-maintenance.sh[349]:    INFO  Configuration cached successfully.
Aug 21 07:58:18 host systemd[1]: Finished speedtest-tracker-setup.service.
```
No test at all:
https://github.com/user-attachments/assets/84045a4c-9ca8-4ec6-b651-c58aade4f433

And then with the `SPEEDTEST_SCHEDULE` option.
```nix
services.speedtest-tracker = {
      enable = true;
      enableNginx = true;
      virtualHost = "https://example.com";
      settings = {
        APP_KEY_FILE = "${config.age.secrets.speedtest-app-key.path}";
        SPEEDTEST_SCHEDULE = "*/30 * * * *";
      };
    };
```
Result:
 speedtest-tracker-scheduler:
```log
Aug 21 08:38:05 host systemd[1]: Starting Speedtest Tracker scheduler...
Aug 21 08:38:07 host 66g6c2lryqpkm8qfpri3zff7da5dbixw-speedtest-tracker-schedule-run.sh[2286]:   2026-08-21 06:38:07 Running [Callback] ......................... 3.62ms DONE
Aug 21 08:38:07 host systemd[1]: speedtest-tracker-scheduler.service: Deactivated successfully.
Aug 21 08:38:07 host systemd[1]: Finished Speedtest Tracker scheduler.
Aug 21 08:38:07 host systemd[1]: speedtest-tracker-scheduler.service: Consumed 628ms CPU time over 1.192s wall clock time, 63.8M memory peak, 5.6M memory swap peak, 209.2M read from disk, 12.3M written to disk.
```
speedtest-tracker-queue-worker:
```log
Aug 21 08:23:06 host systemd[1]: Started Speedtest Tracker queue worker.
Aug 21 08:30:07 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:07 App\Jobs\Ookla\StartSpeedtestJob ............... RUNNING
Aug 21 08:30:07 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:07 App\Jobs\Ookla\StartSpeedtestJob ......... 189.60ms DONE
Aug 21 08:30:07 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:07 App\Jobs\CheckForInternetConnectionJob ......... RUNNING
Aug 21 08:30:07 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]: [2026-08-21 06:30:07] production.DEBUG: Pinged hostname {"host":"icanhazip.com","data":{"success":false,"error":"unkno>
Aug 21 08:30:07 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]: [2026-08-21 06:30:07] production.DEBUG: Pinged failed, falling back to HTTP connectivity check
Aug 21 08:30:07 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]: [2026-08-21 06:30:07] production.DEBUG: HTTP fallback connectivity check succeeded {"url":"https://icanhazip.com"}
Aug 21 08:30:07 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:07 App\Jobs\CheckForInternetConnectionJob ... 238.47ms DONE
Aug 21 08:30:07 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:07 App\Jobs\Ookla\SkipSpeedtestJob ................ RUNNING
Aug 21 08:30:08 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:08 App\Jobs\Ookla\SkipSpeedtestJob ........... 42.96ms DONE
Aug 21 08:30:08 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:08 App\Jobs\Ookla\SelectSpeedtestServerJob ........ RUNNING
Aug 21 08:30:08 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:08 App\Jobs\Ookla\SelectSpeedtestServerJob ... 38.59ms DONE
Aug 21 08:30:08 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:08 App\Jobs\Ookla\RunSpeedtestJob ................. RUNNING
Aug 21 08:30:33 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:33 App\Jobs\Ookla\RunSpeedtestJob ................ 25s DONE
Aug 21 08:30:33 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:33 App\Jobs\Ookla\BenchmarkSpeedtestJob ........... RUNNING
Aug 21 08:30:33 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:33 App\Jobs\Ookla\BenchmarkSpeedtestJob ...... 53.54ms DONE
Aug 21 08:30:33 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:33 App\Jobs\Ookla\CompleteSpeedtestJob ............ RUNNING
Aug 21 08:30:33 host ikmsi20nfzrgmzmixp86dpj2fr9cvjhb-speedtest-tracker-queue-work---sleep=3---tries=3.sh[349]:   2026-08-21 06:30:33 App\Jobs\Ookla\CompleteSpeedtestJob ....... 78.81ms DONE
```
speedtest-tracker-setup:
```log
Aug 21 08:23:02 host systemd[1]: Starting speedtest-tracker-setup.service...
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:    INFO  Discovering packages.
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   anourvalar/eloquent-serialize ......................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   blade-ui-kit/blade-heroicons .......................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   blade-ui-kit/blade-icons .............................................. DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   codewithdennis/filament-simple-alert .................................. DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/actions ...................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/filament ..................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/forms ........................................................ DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/infolists .................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/notifications ................................................ DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/query-builder ................................................ DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/schemas ...................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/spatie-laravel-settings-plugin ............................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/support ...................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/tables ....................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   filament/widgets ...................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   kirschbaum-development/eloquent-power-joins ........................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   laravel-notification-channels/telegram ................................ DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   laravel/sanctum ....................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   livewire/livewire ..................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   lorisleiva/laravel-actions ............................................ DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   lorisleiva/lody ....................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   nesbot/carbon ......................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   nunomaduro/termwind ................................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   ryangjchandler/blade-capture-directive ................................ DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   secondnetwork/blade-tabler-icons ...................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   spatie/laravel-json-api-paginate ...................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   spatie/laravel-query-builder .......................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   spatie/laravel-settings ............................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[323]:   spatie/laravel-webhook-server ......................................... DONE
Aug 21 08:23:04 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[335]:    INFO  Nothing to migrate.
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:    INFO  Clearing cached bootstrap files.
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   config ......................................................... 1.71ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   cache ......................................................... 18.06ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   compiled ....................................................... 0.83ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   events ......................................................... 0.72ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   routes ......................................................... 0.48ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   views ......................................................... 10.66ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   blade-icons .................................................... 0.25ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   filament ....................................................... 1.07ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[338]:   laravel-settings ............................................... 0.29ms DONE
Aug 21 08:23:05 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[341]:    INFO  Blade templates cached successfully.
Aug 21 08:23:06 host djjp8j323s946yj8li2hpnpamy688mzq-speedtest-tracker-maintenance.sh[344]:    INFO  Configuration cached successfully.
Aug 21 08:23:06 host systemd[1]: Finished speedtest-tracker-setup.service.
```
There is one test:
https://github.com/user-attachments/assets/fb666dc2-0823-4e11-92ee-8b6babbf7d0a

So the error is the missing `SPEEDTEST_SCHEDULE` option.
Why I'm not using this? I want to have a dynamic interval for the tests (10 minutes in my case). When I run the tests via cron, they always run exactly every 30 minutes (in my case). But that’s not ideal during peak load times, etc. It’s also better for the target system if the tests don’t all run on the hour and half-hour.
