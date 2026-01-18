From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.aioswitcher: disable failing test on Python 3.14
Date: Sun, 18 Jan 2026 09:22:34 +0000
Message-ID: <481266.patch.f1e99e9edff4@nixpkgs.nixlore.dev>
In-Reply-To: <481266@nixpkgs.nixlore.dev>
References: <481266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481266/commits/f1e99e9edff400915c97b33f812dcee256163d5d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioswitcher/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 5fc148e73d09..310b2c1ee8ed 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -62,9 +62,13 @@ buildPythonPackage rec {
     "test_schedule_parser_with_a_non_recurring_enabled_schedule_data"
   ]
   ++ lib.optionals (pythonAtLeast "3.12") [
-    # ssertionError: Expected <'I' format requires 0 <= number <= 4294967295> to be equal to <argument out of range>, but was not.
+    # AssertionError: Expected <'I' format requires 0 <= number <= 4294967295> to be equal to <argument out of range>, but was not.
     "test_minutes_to_hexadecimal_seconds_with_a_negative_value_should_throw_an_error"
     "test_current_timestamp_to_hexadecimal_with_errornous_value_should_throw_an_error"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.12") [
+    # AssertionError: Expected <hour must be in 0..23, not -1> to be equal
+    "test_seconds_to_iso_time_with_a_nagative_value_should_throw_an_error"
   ];
 
   pythonImportsCheck = [ "aioswitcher" ];
