From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bork: fix build
Date: Mon, 23 Mar 2026 06:10:15 +0000
Message-ID: <502425.patch.db43a0a47823@nixpkgs.nixlore.dev>
In-Reply-To: <502425@nixpkgs.nixlore.dev>
References: <502425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502425/commits/db43a0a478231bf8bc72f232346c6b0b5ae2282d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bork/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index 6c4e3c3bc4a4..1a7e437eae07 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -8,9 +8,12 @@
   setuptools,
   build,
   coloredlogs,
+  homf,
   packaging,
   pip,
+  pydantic,
   urllib3,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -38,8 +41,10 @@ buildPythonPackage rec {
   dependencies = [
     build
     coloredlogs
+    homf
     packaging
     pip
+    pydantic
     urllib3
   ];
 
@@ -49,13 +54,18 @@ buildPythonPackage rec {
     "bork.cli"
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   disabledTestMarks = [ "network" ];
 
   disabledTests = [
     # tries to call python -m bork
     "test_repo"
+    # Attempt to install packages via pip
+    "test_builder_cwd"
+    "test_builder_order"
   ];
 
   passthru.tests = callPackage ./tests.nix { };
