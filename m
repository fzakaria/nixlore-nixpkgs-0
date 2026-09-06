From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] home-assistant: 2026.9.0 -> 2026.9.1
Date: Sun, 06 Sep 2026 01:28:49 +0000
Message-ID: <560380.patch.09791a4545e5@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/09791a4545e5353e900f7eedca1ec0c2aae00e7b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/core/compare/2026.9.0...2026.9.1

Changelog: https://github.com/home-assistant/core/releases/tag/2026.9.1
---
 .../home-assistant/component-packages.nix     |  2 +-
 pkgs/servers/home-assistant/default.nix       | 12 +++--------
 pkgs/servers/home-assistant/tests.nix         | 21 -------------------
 3 files changed, 4 insertions(+), 31 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index fbdfe4db5f13..75e5646701fa 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.9.0";
+  version = "2026.9.1";
   components = {
     "3_day_blinds" =
       ps: with ps; [
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 16858bc0c598..c9c17078d8f6 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -271,7 +271,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.9.0";
+  hassVersion = "2026.9.1";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -292,13 +292,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-55LMI4jVn4+UU9VDjigSLxv2A6veOzJQnEfcCfXAUtc=";
+    hash = "sha256-YaTWD5uKRjA9T0VKVh0miusR7nVuGZCsexPlYfED7ew=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-rBQMDXArcD7LHmwqLMerhKsHDo90917J22f7252HtsI=";
+    hash = "sha256-zeCzwWuVoVuBgtLz64dOc2ifcui87rY5nUKVJyQIFCs=";
   };
 
   build-system = with python3Packages; [
@@ -493,12 +493,6 @@ python3Packages.buildPythonApplication rec {
     "tests/test_test_fixtures.py::test_evict_faked_translations"
     "tests/helpers/test_backup.py::test_async_get_manager"
     "tests/helpers/test_trigger.py::test_platform_multiple_triggers[sync_action]"
-    # various failing after python-updates
-    "tests/helpers/test_entity_platform.py::test_platform_warn_slow_setup" # ValueError: not enough values to unpack (expected 2, got 0)
-    "tests/helpers/test_entity_component.py::test_set_scan_interval_via_config" # assert 10 == 30.0
-    "tests/helpers/test_entity_component.py::test_set_entity_namespace_via_config" # AssertionError: assert [] == ['test_domain...named_device']
-    # orjson 3.12.0 slightly changed an asserted error message
-    "tests/helpers/test_storage.py::test_loading_corrupt_core_file"
   ];
 
   preCheck = ''
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index b8f6881a289c..59ec9c9e28b4 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -118,11 +118,6 @@ let
       "tests/components/ecovacs/test_vacuum.py::test_clean_area_no_map"
       "tests/components/ecovacs/test_vacuum.py::test_clean_area_invalid_map_id"
     ];
-    izone = [
-      # [2026.7.2] Failed: Description not found for placeholder `host` in component.izone.config.step.confirm.description
-      "tests/components/izone/test_config_flow.py::test_not_found"
-      "tests/components/izone/test_config_flow.py::test_found"
-    ];
     jellyfin = [
       # AssertionError: assert 'audio/x-flac' == 'audio/flac'
       "tests/components/jellyfin/test_media_source.py::test_resolve"
@@ -136,22 +131,10 @@ let
       "tests/components/minecraft_server/test_init.py"
       "tests/components/minecraft_server/test_sensor.py"
     ];
-    netatmo = [
-      # [2026.7.2] Language string mismatch (id vs ID)
-      "tests/components/netatmo/test_media_source.py::test_async_browse_media"
-    ];
-    remote_calendar = [
-      # [2026.8.0] AssertionError: assert '2026-05-18 06:40:00' == '2026-05-19 08:00:00'
-      "tests/components/remote_calendar/test_calendar.py::test_coordinator_refresh_updates_upcoming_event_state"
-    ];
     systemmonitor = [
       # sandbox doesn't grant access to /sys/class/power_supply
       "tests/components/systemmonitor/test_config_flow.py::test_add_and_remove_processes"
     ];
-    wmspro = [
-      # [2026.7.2] Outdated snapshot
-      "tests/components/wmspro/test_number.py::test_number_update"
-    ];
   };
 
   extraDisabledTests = {
@@ -167,10 +150,6 @@ let
       # disabled via nixos-was-never-supported.patch
       "test_deprecated_installation_issue_core"
     ];
-    smlight = [
-      # [2026.7.1] outdated snapshot
-      "test_entry_diagnostics"
-    ];
     zeroconf = [
       # multicast socket bind, not possible in the sandbox
       "test_subscribe_discovery"
