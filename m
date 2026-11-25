From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matter-python-client: 1.5.5 -> 1.6.0
Date: Wed, 25 Nov 2026 16:43:57 +0000
Message-ID: <592848.c7168445557@nixpkgs.nixlore.dev>
In-Reply-To: <592848@nixpkgs.nixlore.dev>
References: <592848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592848#issuecomment-7168445557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592848`
Commit: `fc99a9c63b4aec88077efd87e1c9462d92c0fc38`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tests.home-assistant-components.cloud
- tests.home-assistant-components.onedrive

  ✅ 28 packages built:

- python314Packages.matter-python-client
- python313Packages.matter-python-client
- tests.home-assistant-components.abrp
- tests.home-assistant-components.alexa
- tests.home-assistant-components.default_config
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.cast
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.http
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.automation
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.script
- tests.home-assistant-components.rachio
- tests.home-assistant-components.watts
- tests.home-assistant-components.toon
- tests.home-assistant-components.withings
- tests.home-assistant-components.yolink
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.yale
- tests.home-assistant-components.august

---

tests.home-assistant-components.cloud
<pre>2026-11-25 16:40:10.553 DEBUG    MainThread homeassistant.components.backup:manager.py:609 Uploading backup test-backup to agent cloud.cloud as is
2026-11-25 16:40:10.553 DEBUG    MainThread homeassistant.components.backup:coordinator.py:65 Received backup event: UploadBackupEvent(manager_state=&lt;BackupManagerState.RECEIVE_BACKUP: &#x27;receive_backup&#x27;&gt;, agent_id=&#x27;cloud.cloud&#x27;, uploaded_bytes=0, total_bytes=14358124749)
2026-11-25 16:40:10.554 DEBUG    MainThread homeassistant.components.backup:update_coordinator.py:594 Finished fetching backup data in 0.000 seconds (success: True)
2026-11-25 16:40:10.555 ERROR    MainThread homeassistant.components.backup:manager.py:716 Upload failed for cloud.cloud: The backup size of 13.37GB is too large to be uploaded to Home Assistant Link
2026-11-25 16:40:10.555 DEBUG    MainThread homeassistant.components.backup:coordinator.py:65 Received backup event: ReceiveBackupEvent(manager_state=&lt;BackupManagerState.RECEIVE_BACKUP: &#x27;receive_backup&#x27;&gt;, reason=None, stage=None, state=&lt;ReceiveBackupState.COMPLETED: &#x27;completed&#x27;&gt;)
2026-11-25 16:40:10.556 DEBUG    MainThread homeassistant.components.backup:update_coordinator.py:594 Finished fetching backup data in 0.000 seconds (success: True)
2026-11-25 16:40:10.556 DEBUG    MainThread homeassistant.components.backup:manager.py:1509 Backup state: receive_backup -&gt; idle
2026-11-25 16:40:10.556 DEBUG    MainThread homeassistant.components.backup:coordinator.py:65 Received backup event: IdleEvent(manager_state=&lt;BackupManagerState.IDLE: &#x27;idle&#x27;&gt;)
2026-11-25 16:40:10.556 DEBUG    MainThread homeassistant.components.backup:update_coordinator.py:594 Finished fetching backup data in 0.000 seconds (success: True)
2026-11-25 16:40:10.557 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [25/Nov/2026:16:40:10 +0000] &quot;POST /api/backup/upload?agent_id=cloud.cloud HTTP/1.1&quot; 201 242 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.5&quot;
2026-11-25 16:40:10.558 DEBUG    MainThread homeassistant.helpers.storage:storage.py:651 Writing data for backup to /build/source/tests/testing_config/.storage/backup
--------------------------- Captured stderr teardown ---------------------------
WARNING:pytest_homeassistant.plugins:Lingering timer after test &lt;TimerHandle when=82851.502206489 _run_async_call_action(&lt;HomeAssistant STOPPED&gt;, &lt;Job cloud startup repairs HassJobType.Coroutinefunction &lt;function async_setup.&lt;locals&gt;.async_startup_repairs at 0x7fffcd93c250&gt;&gt;) at /build/source/homeassistant/helpers/event.py:1413 created at /build/source/homeassistant/helpers/event.py:1458&gt;
---------------------------- Captured log teardown -----------------------------
2026-11-25 16:40:10.727 WARNING  MainThread pytest_homeassistant.plugins:plugins.py:484 Lingering timer after test &lt;TimerHandle when=82851.502206489 _run_async_call_action(&lt;HomeAssistant STOPPED&gt;, &lt;Job cloud startup repairs HassJobType.Coroutinefunction &lt;function async_setup.&lt;locals&gt;.async_startup_repairs at 0x7fffcd93c250&gt;&gt;) at /build/source/homeassistant/helpers/event.py:1413 created at /build/source/homeassistant/helpers/event.py:1458&gt;
--------------------------- snapshot report summary ----------------------------
19 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/cloud/test_backup.py::test_agents_upload_fail_non_retryable[side_effect0-The backup size of 13.37GB is too large to be uploaded to Home Assistant Cloud] - AssertionError: assert &#x27;The backup size of 13.37GB is too large to be uploa...
=================== 1 failed, 533 passed in 66.54s (0:01:06) ===================</pre>

tests.home-assistant-components.onedrive
<pre>INFO:homeassistant.helpers.entity_registry:Registered new sensor.onedrive entity: sensor.my_drive_used_storage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.onedrive entity: sensor.my_drive_remaining_storage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.onedrive entity: sensor.my_drive_drive_state
------------------------------ Captured log call -------------------------------
2026-11-25 16:41:11.120 INFO     MainThread homeassistant.setup:setup.py:389 Setting up onedrive
2026-11-25 16:41:11.124 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded sensor from homeassistant.components.sensor
2026-11-25 16:41:11.125 INFO     MainThread homeassistant.setup:setup.py:389 Setting up sensor
2026-11-25 16:41:11.125 INFO     MainThread homeassistant.components.sensor:entity_platform.py:491 Setting up onedrive.sensor
2026-11-25 16:41:11.127 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.onedrive entity: sensor.my_drive_total_available_storage
2026-11-25 16:41:11.127 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.onedrive entity: sensor.my_drive_used_storage
2026-11-25 16:41:11.128 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.onedrive entity: sensor.my_drive_remaining_storage
2026-11-25 16:41:11.128 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.onedrive entity: sensor.my_drive_drive_state
--------------------------- snapshot report summary ----------------------------
10 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/onedrive/test_init.py::test_data_cap_issues[critical-drive_almost_full-True] - Failed: Description not found for placeholder `name` in component.onedrive....
ERROR tests/components/onedrive/test_init.py::test_data_cap_issues[critical-drive_full-False] - Failed: Description not found for placeholder `name` in component.onedrive....
ERROR tests/components/onedrive/test_init.py::test_data_cap_issues[exceeded-drive_almost_full-False] - Failed: Description not found for placeholder `name` in component.onedrive....
ERROR tests/components/onedrive/test_init.py::test_data_cap_issues[exceeded-drive_full-True] - Failed: Description not found for placeholder `name` in component.onedrive....
========================= 97 passed, 4 errors in 9.33s =========================</pre>
