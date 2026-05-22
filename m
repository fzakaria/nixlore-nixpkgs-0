From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: 2026.4.5 -> 2026.5.0
Date: Fri, 22 May 2026 08:03:52 +0000
Message-ID: <522945.patch.43b38c0b6232@nixpkgs.nixlore.dev>
In-Reply-To: <522945@nixpkgs.nixlore.dev>
References: <522945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522945/commits/43b38c0b623247ab0f163c608d254867c2e1e2f3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://esphome.io/changelog/2026.5.0/
---
 pkgs/by-name/es/esphome/dashboard.nix                  |  4 ++--
 pkgs/by-name/es/esphome/package.nix                    |  7 ++++---
 .../es/esphome/platformio-binary-reference.patch       | 10 +++++-----
 3 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/es/esphome/dashboard.nix b/pkgs/by-name/es/esphome/dashboard.nix
index 8c9df558a942..180acf1ef55c 100644
--- a/pkgs/by-name/es/esphome/dashboard.nix
+++ b/pkgs/by-name/es/esphome/dashboard.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "esphome-dashboard";
-  version = "20260408.1";
+  version = "20260425.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "dashboard";
     tag = finalAttrs.version;
-    hash = "sha256-OY7s/b0rWmjI9QfmEwj3VxbTFrj99fyf9x1tPl24RbI=";
+    hash = "sha256-OhvRPIvytLmWkIvO45arikC3+7WCTdsEOwswuSAx0XA=";
   };
 
   npmDeps = fetchNpmDeps {
diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 22cb5466bb4e..248875cd35d1 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -33,14 +33,14 @@ let
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.4.5";
+  version = "2026.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-uMlkrHg4cZYsdSv8D8U57mEZnjwcRkJe2zKI8VFsTRk=";
+    hash = "sha256-oWlzpBzDOSrXv+gOnFSL7TQqDZJc3oN2RoAW2ywFCGo=";
   };
 
   patches = [
@@ -73,7 +73,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools==82.0.1" "setuptools" \
-      --replace-fail "wheel>=0.43,<0.47" "wheel"
+      --replace-fail "wheel>=0.43,<0.48" "wheel"
   '';
 
   # Remove esptool and platformio from requirements
@@ -189,6 +189,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     # Patched to run platformio without the esphome wrapper
     "test_run_platformio_cli_strips_win_long_path_prefix"
     "test_run_platformio_cli_does_not_set_pythonexepath_without_strip"
+    "test_patch_file_downloader_recovers_against_real_server"
   ];
 
   passthru = {
diff --git a/pkgs/by-name/es/esphome/platformio-binary-reference.patch b/pkgs/by-name/es/esphome/platformio-binary-reference.patch
index 42c3a16fa3b8..f67c87790d11 100644
--- a/pkgs/by-name/es/esphome/platformio-binary-reference.patch
+++ b/pkgs/by-name/es/esphome/platformio-binary-reference.patch
@@ -1,12 +1,12 @@
-diff --git a/esphome/platformio_api.py b/esphome/platformio_api.py
-index 81ff01306..2dfa523dd 100644
---- a/esphome/platformio_api.py
-+++ b/esphome/platformio_api.py
+diff --git a/esphome/platformio/toolchain.py b/esphome/platformio/toolchain.py
+index 073e134ac4..2dfa523ddc 100644
+--- a/esphome/platformio/toolchain.py
++++ b/esphome/platformio/toolchain.py
 @@ -64,7 +64,7 @@ def run_platformio_cli(*args, **kwargs) -> str | int:
          # a user-provided value (or the unmodified path on platforms that
          # don't need the strip).
          os.environ["PYTHONEXEPATH"] = python_exe
--    cmd = [python_exe, "-m", "esphome.platformio_runner"] + list(args)
+-    cmd = [python_exe, "-m", "esphome.platformio.runner"] + list(args)
 +    cmd = ["platformio"] + list(args)
  
      return run_external_process(*cmd, **kwargs)
