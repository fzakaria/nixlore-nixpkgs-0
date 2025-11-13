From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] esphome: add passthru.tests.esphomeWithIntegrationTests
Date: Thu, 13 Nov 2025 01:13:32 +0000
Message-ID: <461102.patch.3f80e78741bc@nixpkgs.nixlore.dev>
In-Reply-To: <461102@nixpkgs.nixlore.dev>
References: <461102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461102/commits/3f80e78741bcf20cb2a57b919d126c45adbee9bb
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 2ae6e5929688..48c262b3fd81 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -8,8 +8,11 @@
   platformio,
   esptool,
   git,
+  gcc,
   versionCheckHook,
   nixosTests,
+  esphome,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -112,6 +115,7 @@ python.pkgs.buildPythonApplication rec {
     # git is used in esphome/git.py
     "--prefix PATH : ${
       lib.makeBinPath [
+        gcc
         platformio
         esptool
         git
@@ -131,13 +135,16 @@ python.pkgs.buildPythonApplication rec {
     with python.pkgs;
     [
       hypothesis
-      mock
       pytest-asyncio
       pytest-cov-stub
       pytest-mock
+      pytest-xdist
       pytestCheckHook
     ]
-    ++ [ versionCheckHook ];
+    ++ [
+      versionCheckHook
+      writableTmpDirAsHomeHook
+    ];
 
   disabledTestPaths = [
     # platformio builds; requires networking for dependency resolution
@@ -145,6 +152,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   preCheck = ''
+    # Tests call wrapped esphome
     export PATH=$PATH:$out/bin
   '';
 
@@ -182,6 +190,12 @@ python.pkgs.buildPythonApplication rec {
     tests = {
       inherit (nixosTests) esphome;
       inherit (nixosTests) esphome-dashboard;
+      esphomeWithIntegrationTests = esphome.overrideAttrs (oldAttrs: {
+        disabledTestPaths = [ ];
+        enabledTestPaths = [
+          "tests/integration"
+        ];
+      });
     };
   };
 
