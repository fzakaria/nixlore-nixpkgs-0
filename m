From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.cle: 9.2.154 -> 9.2.197
Date: Thu, 05 Feb 2026 16:45:09 +0000
Message-ID: <487341.patch.a490983ea86b@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341/commits/a490983ea86b0be208704cda1c08d60ad033699d
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cle/default.nix            | 35 +++++++++++++++++--
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index fa07d7d0cd77..690a324c2d0e 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -1,4 +1,6 @@
 {
+  stdenv,
+  fetchpatch,
   lib,
   archinfo,
   buildPythonPackage,
@@ -12,18 +14,23 @@
   setuptools,
   sortedcontainers,
   nix-update-script,
+  arpy,
+  minidump,
+  pyxbe,
+  pyxdia,
+  uefi-firmware-parser,
 }:
 
 let
   # The binaries are following the argr projects release cycle
-  version = "9.2.154";
+  version = "9.2.197";
 
   # Binary files from https://github.com/angr/binaries (only used for testing and only here)
   binaries = fetchFromGitHub {
     owner = "angr";
     repo = "binaries";
     tag = "v${version}";
-    hash = "sha256-XXJBySIT3ylK1nd3suP2bq4bVSVah/1XhOmkEONbCoY=";
+    hash = "sha256-x5Ot4UlJelvYANQc8h0O6FlMEEKtdWDrrQ1ku1cwey4=";
   };
 in
 buildPythonPackage rec {
@@ -35,9 +42,20 @@ buildPythonPackage rec {
     owner = "angr";
     repo = "cle";
     tag = "v${version}";
-    hash = "sha256-rWbZzm5hWi/C+te8zeQChxqYHO0S795tJ6Znocq9TTs=";
+    hash = "sha256-8hA4r1y5tItyWPGJCMQnmLx1fRfEGjmGH86x+9WqSRQ=";
   };
 
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    (fetchpatch {
+      url = "https://github.com/angr/cle/commit/6d41df8b0d2523b5a6c1e7c80a0be9d439c72642.patch";
+      hash = "sha256-c+I0jxlKsoPFX7DK/icZ+3QrAAQRjuXOlWdKrH5jMNw=";
+      revert = true;
+    })
+  ];
+
+  pythonRelaxDeps = [ "arpy" ];
+  pythonRemoveDeps = lib.optionals stdenv.hostPlatform.isDarwin [ "pyxdia" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -48,6 +66,13 @@ buildPythonPackage rec {
     pyelftools
     pyvex
     sortedcontainers
+    arpy
+    minidump
+    pyxbe
+    uefi-firmware-parser
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    pyxdia
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -72,6 +97,10 @@ buildPythonPackage rec {
     "test_remote_file_map"
   ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/test_pe.py"
+  ];
+
   pythonImportsCheck = [ "cle" ];
 
   passthru.updateScript = nix-update-script { };
