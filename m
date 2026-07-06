From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] esptool: 5.3.0 -> 5.3.1
Date: Mon, 06 Jul 2026 01:22:59 +0000
Message-ID: <538833.patch.ca78a3ad0659@nixpkgs.nixlore.dev>
In-Reply-To: <538833@nixpkgs.nixlore.dev>
References: <538833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538833/commits/ca78a3ad06590ce3f9fe565456f184947a3c8db6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/espressif/esptool/compare/v5.3.0...v5.3.1

Changelog: https://github.com/espressif/esptool/blob/v5.3.1/CHANGELOG.md
---
 pkgs/by-name/es/esptool/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
index 6480217bb0a1..ad28a37876d6 100644
--- a/pkgs/by-name/es/esptool/package.nix
+++ b/pkgs/by-name/es/esptool/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  addBinToPathHook,
   fetchFromGitHub,
   python3Packages,
   softhsm,
@@ -8,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "esptool";
-  version = "5.3.0";
+  version = "5.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "espressif";
     repo = "esptool";
     tag = "v${version}";
-    hash = "sha256-NRfXLf8u35/9RD1QxEuV06K3h030qXj5GM+QjvLC6FM=";
+    hash = "sha256-oHQ6rkMnzvjtP/dg+tyc7Dw+D/WuWDqRwqePKBBnjCw=";
   };
 
   postPatch = ''
@@ -77,6 +78,7 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs =
     with python3Packages;
     [
+      addBinToPathHook
       pyelftools
       pytestCheckHook
       requests
@@ -84,10 +86,6 @@ python3Packages.buildPythonApplication rec {
     ]
     ++ lib.concatAttrValues optional-dependencies;
 
-  preCheck = ''
-    export PATH="$out/bin:$PATH"
-  '';
-
   pytestFlags = [
     "-m"
     "host_test"
@@ -102,12 +100,10 @@ python3Packages.buildPythonApplication rec {
     "test_esp_rfc2217_server_py"
   ];
 
-  postCheck = ''
+  preCheck = ''
     export SOFTHSM2_CONF=$(mktemp)
     echo "directories.tokendir = $(mktemp -d)" > "$SOFTHSM2_CONF"
     ./ci/setup_softhsm2.sh
-
-    pytest test/test_espsecure_hsm.py
   '';
 
   meta = {
