From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchtastic: 0.11.4 -> 0.11.5
Date: Sat, 14 Nov 2026 11:50:21 +0000
Message-ID: <588101.patch.98f88c95e816@nixpkgs.nixlore.dev>
In-Reply-To: <588101@nixpkgs.nixlore.dev>
References: <588101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588101/commits/98f88c95e8166050449fecc727e4e38132118ffe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jeremiah-k/fetchtastic/releases/tag/0.11.5
---
 pkgs/by-name/fe/fetchtastic/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/fetchtastic/package.nix b/pkgs/by-name/fe/fetchtastic/package.nix
index 5b14077edad5..34b5aaf2d22d 100644
--- a/pkgs/by-name/fe/fetchtastic/package.nix
+++ b/pkgs/by-name/fe/fetchtastic/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "fetchtastic";
-  version = "0.11.4";
+  version = "0.11.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeremiah-k";
     repo = "fetchtastic";
     tag = finalAttrs.version;
-    hash = "sha256-lENZNA1dMDBVKxF2wTiwpgTT0/PFVmxidJfEV9j1SyY=";
+    hash = "sha256-D/qCqjgG3weVV2hBnOTEmtlsmhHo869/FeeX/zG+mV4=";
   };
 
   pythonRelaxDeps = [ "platformdirs" ];
@@ -42,12 +42,20 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "fetchtastic" ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    "test_cli_cold_import_in_fresh_interpreter"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "test_download_firmware_success"
     "test_get_target_path_for_release"
     "test_platform_functions"
   ];
 
+  disabledTestPaths = [
+    # Tests requires bash, pip, uv, etc.
+    "tests/test_install_scripts.py"
+  ];
+
   meta = {
     description = "Utility for downloading and managing the latest Meshtastic firmware releases";
     homepage = "https://github.com/jeremiah-k/fetchtastic";
