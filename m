From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 06 Aug 2026 00:55:23 +0000
Message-ID: <549709.patch.572ede485993@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709/commits/572ede485993c839e294988bb8027f63722fc287
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/esphome/releases/tag/2026.7.0
https://github.com/esphome/esphome/releases/tag/2026.7.1
https://github.com/esphome/esphome/releases/tag/2026.7.2
https://github.com/esphome/esphome/releases/tag/2026.7.3
https://github.com/esphome/esphome/releases/tag/2026.7.4
https://github.com/esphome/esphome/releases/tag/2026.8.0
---
 pkgs/by-name/es/esphome/dashboard.nix | 60 ---------------------------
 pkgs/by-name/es/esphome/package.nix   | 24 +++++------
 pkgs/by-name/es/esphome/update.nix    | 33 ---------------
 3 files changed, 12 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/by-name/es/esphome/dashboard.nix
 delete mode 100644 pkgs/by-name/es/esphome/update.nix

diff --git a/pkgs/by-name/es/esphome/dashboard.nix b/pkgs/by-name/es/esphome/dashboard.nix
deleted file mode 100644
index 0359539d239a..000000000000
--- a/pkgs/by-name/es/esphome/dashboard.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchNpmDeps,
-
-  # build-system
-  setuptools,
-  nodejs,
-  npmHooks,
-
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "esphome-dashboard";
-  version = "20260425.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "esphome";
-    repo = "dashboard";
-    tag = finalAttrs.version;
-    hash = "sha256-OhvRPIvytLmWkIvO45arikC3+7WCTdsEOwswuSAx0XA=";
-  };
-
-  npmDeps = fetchNpmDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-L6tKhijTFAvQwhBBl5Wk6xzI2dtDI6IYfCkiKX75Pvc=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [
-    nodejs
-    npmHooks.npmConfigHook
-  ];
-
-  postPatch = ''
-    # https://github.com/esphome/dashboard/pull/639
-    patchShebangs script/build
-  '';
-
-  preBuild = ''
-    script/build
-  '';
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "esphome_dashboard"
-  ];
-
-  meta = {
-    description = "ESPHome dashboard";
-    homepage = "https://esphome.io/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-})
diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 69f1b4480ae4..d1639f33c576 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   stdenv,
-  callPackage,
   python3Packages,
   fetchFromGitHub,
   installShellFiles,
   platformio,
+  platformio-core,
   esptool,
   git,
   versionCheckHook,
@@ -17,22 +17,20 @@ let
   python = python3Packages.python.override {
     self = python;
     packageOverrides = self: super: {
-      esphome-dashboard = self.callPackage ./dashboard.nix { };
-
       paho-mqtt = self.paho-mqtt_1;
     };
   };
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.6.5";
+  version = "2026.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-4sbc/X86OWN/Bx2sPk3H2lgzGxdQNS6bIspNLAVqHz8=";
+    hash = "sha256-IgNE3+qqptFYL3wuFZWgkoT8bpjMMmI56nQcSMl4i/o=";
   };
 
   patches = [
@@ -64,7 +62,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==82.0.1" "setuptools" \
+      --replace-fail "setuptools==84.0.0" "setuptools" \
       --replace-fail "wheel>=0.43,<0.48" "wheel"
   '';
 
@@ -75,17 +73,17 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     aioesphomeapi
     argcomplete
     bleak
-    cairosvg
     click
     colorama
     cryptography
-    esphome-dashboard
     esphome-glyphsets
+    filelock
     freetype-py
-    icmplib
     jinja2
     paho-mqtt
     pillow
+    platformdirs
+    (toPythonModule (platformio-core.override { python3 = python; }))
     puremagic
     py7zr
     pyparsing
@@ -94,8 +92,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     requests
     resvg-py
     ruamel-yaml
+    ruamel-yaml-clib
     smpclient
-    tornado
     tzdata
     tzlocal
     voluptuous
@@ -128,12 +126,14 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   nativeCheckInputs =
     with python.pkgs;
     [
+      (python3Packages.toPythonModule esptool)
       hypothesis
       mock
       pytest-asyncio
       pytest-cov-stub
       pytest-mock
       pytestCheckHook
+      ruff
     ]
     ++ [
       git
@@ -167,6 +167,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "test_clean_build_empty_cache_dir"
     "test_clean_all"
     "test_clean_all_partial_exists"
+    "test_get_platformio_config_returns_project_config"
+    "test_resolve_registry_version_raises_without_pkg_file"
     # tries to use esptool, which is wrapped in an fhsenv
     "test_upload_using_esptool_passes_crystal_callback"
     "test_upload_using_esptool_path_conversion"
@@ -184,8 +186,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   passthru = {
-    dashboard = python.pkgs.esphome-dashboard;
-    updateScript = callPackage ./update.nix { };
     tests = { inherit (nixosTests) esphome; };
   };
 
diff --git a/pkgs/by-name/es/esphome/update.nix b/pkgs/by-name/es/esphome/update.nix
deleted file mode 100644
index 7d264259ebf9..000000000000
--- a/pkgs/by-name/es/esphome/update.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  writeShellScript,
-  lib,
-  curl,
-  jq,
-  git,
-  gnugrep,
-  gnused,
-  nix-update,
-}:
-
-writeShellScript "update-esphome" ''
-  PATH=${
-    lib.makeBinPath [
-      curl
-      gnugrep
-      gnused
-      jq
-      git
-      nix-update
-    ]
-  }
-
-  LATEST=$(curl https://api.github.com/repos/esphome/esphome/releases/latest | jq -r '.name')
-  echo "Latest version: $LATEST"
-
-  DASHBOARD_VERSION=$(curl https://raw.githubusercontent.com/esphome/esphome/$LATEST/requirements.txt | \
-    grep "esphome-dashboard==" | sed "s/.*=//")
-  echo "Dashboard version: $DASHBOARD_VERSION"
-
-  nix-update esphome.dashboard --version $DASHBOARD_VERSION
-  nix-update esphome --version $LATEST
-''
