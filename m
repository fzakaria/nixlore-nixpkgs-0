From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.highdicom: use test data via passthru from pydicom
Date: Mon, 18 Aug 2025 16:35:03 +0000
Message-ID: <434759.patch.db02b37b7250@nixpkgs.nixlore.dev>
In-Reply-To: <434759@nixpkgs.nixlore.dev>
References: <434759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434759/commits/db02b37b72500619d78e9970b0fcbffa6ebf0f2b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This eliminates a spurious copy of pydicom-data.
---
 .../python-modules/highdicom/default.nix            | 13 +------------
 pkgs/development/python-modules/pydicom/default.nix |  2 ++
 2 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index abfb7f2badd5..d2ac5b94ecda 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -14,14 +14,6 @@
   typing-extensions,
 }:
 
-let
-  test_data = fetchFromGitHub {
-    owner = "pydicom";
-    repo = "pydicom-data";
-    rev = "cbb9b2148bccf0f550e3758c07aca3d0e328e768";
-    hash = "sha256-nF/j7pfcEpWHjjsqqTtIkW8hCEbuQ3J4IxpRk0qc1CQ=";
-  };
-in
 buildPythonPackage rec {
   pname = "highdicom";
   version = "0.26.1";
@@ -63,7 +55,7 @@ buildPythonPackage rec {
   preCheck = ''
     export HOME=$TMP/test-home
     mkdir -p $HOME/.pydicom/
-    ln -s ${test_data}/data_store/data $HOME/.pydicom/data
+    ln -s ${pydicom.passthru.pydicom-data}/data_store/data $HOME/.pydicom/data
   '';
 
   disabledTests = [
@@ -94,9 +86,6 @@ buildPythonPackage rec {
     "highdicom.sc"
   ];
 
-  # updates the wrong fetcher
-  passthru.skipBulkUpdate = true;
-
   meta = {
     description = "High-level DICOM abstractions for Python";
     homepage = "https://highdicom.readthedocs.io";
diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index bfab7cb2f30f..ea11dbcf3a97 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -58,6 +58,8 @@ buildPythonPackage rec {
   ]
   ++ optional-dependencies.pixeldata;
 
+  passthru.pydicom-data = test_data;
+
   # Setting $HOME to prevent pytest to try to create a folder inside
   # /homeless-shelter which is read-only.
   # Linking pydicom-data dicom files to $HOME/.pydicom/data
