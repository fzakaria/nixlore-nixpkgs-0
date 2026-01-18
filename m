From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.aioswitcher: migrate to finalAttrs
Date: Sun, 18 Jan 2026 09:22:35 +0000
Message-ID: <481266.patch.563562d157a2@nixpkgs.nixlore.dev>
In-Reply-To: <481266@nixpkgs.nixlore.dev>
References: <481266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481266/commits/563562d157a293abc0861503bc1db2cf77545622
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aioswitcher/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 310b2c1ee8ed..99388853f391 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -16,7 +16,7 @@
   time-machine,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aioswitcher";
   version = "6.0.3";
   pyproject = true;
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = "aioswitcher";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-6wBeAbBiuAZW9kHq/bKC0FMJxkLxM6RZN7RLwbF1ig4=";
   };
 
@@ -66,7 +66,7 @@ buildPythonPackage rec {
     "test_minutes_to_hexadecimal_seconds_with_a_negative_value_should_throw_an_error"
     "test_current_timestamp_to_hexadecimal_with_errornous_value_should_throw_an_error"
   ]
-  ++ lib.optionals (pythonAtLeast "3.12") [
+  ++ lib.optionals (pythonAtLeast "3.14") [
     # AssertionError: Expected <hour must be in 0..23, not -1> to be equal
     "test_seconds_to_iso_time_with_a_nagative_value_should_throw_an_error"
   ];
@@ -76,8 +76,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module to interact with Switcher water heater";
     homepage = "https://github.com/TomerFi/aioswitcher";
-    changelog = "https://github.com/TomerFi/aioswitcher/releases/tag/${src.tag}";
+    changelog = "https://github.com/TomerFi/aioswitcher/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
