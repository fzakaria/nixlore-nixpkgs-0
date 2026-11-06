From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.aioswitcher: 6.3.0 -> 6.4.0
Date: Fri, 06 Nov 2026 01:23:55 +0000
Message-ID: <583840.patch.fd7a6f4eb3d3@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/fd7a6f4eb3d3617f0aad4baa12bce1b6bec038f2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TomerFi/aioswitcher/compare/6.3.0...6.4.0

Changelog: https://github.com/TomerFi/aioswitcher/releases/tag/6.4.0
---
 .../development/python-modules/aioswitcher/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 3fdc060f4ce2..b6c1fd7da78b 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -11,7 +11,6 @@
   pytest-mockservers,
   pytest-resource-path,
   pytestCheckHook,
-  pythonAtLeast,
   pytz,
   time-machine,
 }:
@@ -60,15 +59,6 @@ buildPythonPackage (finalAttrs: {
     "test_schedule_parser_with_a_daily_recurring_enabled_schedule_data"
     "test_schedule_parser_with_a_partial_daily_recurring_enabled_schedule_data"
     "test_schedule_parser_with_a_non_recurring_enabled_schedule_data"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.12") [
-    # AssertionError: Expected <'I' format requires 0 <= number <= 4294967295> to be equal to <argument out of range>, but was not.
-    "test_minutes_to_hexadecimal_seconds_with_a_negative_value_should_throw_an_error"
-    "test_current_timestamp_to_hexadecimal_with_errornous_value_should_throw_an_error"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
-    # AssertionError: Expected <hour must be in 0..23, not -1> to be equal
-    "test_seconds_to_iso_time_with_a_nagative_value_should_throw_an_error"
   ];
 
   pythonImportsCheck = [ "aioswitcher" ];
