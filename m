From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: disable some more flaky tests
Date: Thu, 06 Aug 2026 16:04:57 +0000
Message-ID: <549921.patch.ea14516e85f3@nixpkgs.nixlore.dev>
In-Reply-To: <549921@nixpkgs.nixlore.dev>
References: <549921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549921/commits/ea14516e85f3fb4a8aef054c16acb1f00fd69ed7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They both timed out after 20 seconds according to pytest-timeout on a
machine with some load. Sadly I did not save the logs and they got lost.
---
 pkgs/servers/home-assistant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 8741a57bde2a..fd053232a451 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -486,10 +486,12 @@ python3Packages.buildPythonApplication rec {
     # checks whether pip is installed
     "tests/util/test_package.py::test_check_package_fragment"
     # flaky
+    "tests/test_bootstrap.py::test_bootstrap_does_not_preimport_stage_1_integrations"
     "tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup"
     "tests/test_test_fixtures.py::test_evict_faked_translations"
     "tests/helpers/test_backup.py::test_async_get_manager"
     "tests/helpers/test_trigger.py::test_platform_multiple_triggers[sync_action]"
+    "tests/util/test_thread.py::test_thread_with_exception_invalid"
     # various failing after python-updates
     "tests/helpers/test_entity_platform.py::test_platform_warn_slow_setup" # ValueError: not enough values to unpack (expected 2, got 0)
     "tests/helpers/test_entity_component.py::test_set_scan_interval_via_config" # assert 10 == 30.0
