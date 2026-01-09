From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.pyzstd:_0.18.0_=E2=86=92_0.19.1?=
Date: Fri, 09 Jan 2026 12:21:04 +0000
Message-ID: <478390.patch.8c965fc7a73c@nixpkgs.nixlore.dev>
In-Reply-To: <478390@nixpkgs.nixlore.dev>
References: <478390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478390/commits/8c965fc7a73cb51a3f57dac6d0d3cffef662da0c
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Rogdham/pyzstd/blob/0.19.1/CHANGELOG.md

Notably:
- The project has been completely refactored to use the Zstandard
  implementation from the standard library (PEP-784)
- The refactor has some minor impact on public APIs, such as changing
  the exception raised on invalid input
---
 .../python-modules/pyzstd/default.nix         | 56 ++++++-------------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 19 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
index 6f5393fa7a7b..9e8fcb682b8a 100644
--- a/pkgs/development/python-modules/pyzstd/default.nix
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -1,59 +1,39 @@
 {
+  backports-zstd,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   lib,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
   typing-extensions,
-  zstd-c,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyzstd";
-  version = "0.18.0";
+  version = "0.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Rogdham";
     repo = "pyzstd";
-    tag = version;
-    hash = "sha256-15+GqJ/AMYs1R9ywo+muNVVbPkkzTMj//Zn/PPI+MCI=";
+    tag = finalAttrs.version;
+    hash = "sha256-1oUqnZCBJYu8haFIQ+T2KaSQaa1xnZyJHLzOQg4Fdw8=";
   };
 
-  postPatch = ''
-    # pyzst specifies setuptools<74 because 74+ drops `distutils.msvc9compiler`,
-    # required for Python 3.9 under Windows
-    substituteInPlace pyproject.toml \
-        --replace-fail '"setuptools>=64,<74"' '"setuptools"'
-
-    # pyzst needs a copy of upstream zstd's license
-    ln -s ${zstd-c.src}/LICENSE zstd
-  '';
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
   build-system = [
-    setuptools
-  ];
-
-  dependencies = lib.optionals (pythonOlder "3.13") [
-    typing-extensions
+    hatchling
+    hatch-vcs
   ];
 
-  pythonRelaxDeps = [
-    "typing-extensions"
-  ];
-
-  buildInputs = [
-    zstd-c
-  ];
-
-  pypaBuildFlags = [
-    "--config-setting=--global-option=--dynamic-link-zstd"
-  ];
+  dependencies =
+    lib.optionals (pythonOlder "3.13") [
+      typing-extensions
+    ]
+    ++ lib.optionals (pythonOlder "3.14") [
+      backports-zstd
+    ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -66,7 +46,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings to Zstandard (zstd) compression library";
     homepage = "https://pyzstd.readthedocs.io";
-    changelog = "https://github.com/Rogdham/pyzstd/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/Rogdham/pyzstd/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       MattSturgeon
@@ -74,4 +54,4 @@ buildPythonPackage rec {
       PopeRigby
     ];
   };
-}
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b60dcaf2b9a..757e031baf8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15940,7 +15940,7 @@ self: super: with self; {
 
   pyzmq = callPackage ../development/python-modules/pyzmq { };
 
-  pyzstd = callPackage ../development/python-modules/pyzstd { zstd-c = pkgs.zstd; };
+  pyzstd = callPackage ../development/python-modules/pyzstd { };
 
   pyzx = callPackage ../development/python-modules/pyzx { };
 
