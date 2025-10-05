From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: 2025.8.4 -> 2025.9.3
Date: Sun, 05 Oct 2025 00:17:32 +0000
Message-ID: <448693.patch.7243aecfa2f4@nixpkgs.nixlore.dev>
In-Reply-To: <448693@nixpkgs.nixlore.dev>
References: <448693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448693/commits/7243aecfa2f4d18d6319193ddfc74356c5715c9f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/esphome/releases/tag/2025.9.0
https://github.com/esphome/esphome/releases/tag/2025.9.1
https://github.com/esphome/esphome/releases/tag/2025.9.2
https://github.com/esphome/esphome/releases/tag/2025.9.3
---
 pkgs/by-name/es/esphome/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index e32303ce5d03..5cc5a34e8202 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -34,14 +34,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "esphome";
-  version = "2025.8.4";
+  version = "2025.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = version;
-    hash = "sha256-L3CKfZGPEaMv9nmKX0S9qRXtZrfleQqgN3KHJjIEZew=";
+    hash = "sha256-9x4uf0gHCGYLq0gr0MoAp0sk9p82zdH41PaELph0fv0=";
   };
 
   patches = [
@@ -167,6 +167,14 @@ python.pkgs.buildPythonApplication rec {
 
   doInstallCheck = true;
 
+  disabledTests = [
+    # tries to import platformio, which is wrapped in an fhsenv
+    "test_clean_build"
+    "test_clean_build_empty_cache_dir"
+    # AssertionError: Expected 'run_external_command' to have been called once. Called 0 times.
+    "test_run_platformio_cli_sets_environment_variables"
+  ];
+
   versionCheckProgramArg = "--version";
 
   passthru = {
