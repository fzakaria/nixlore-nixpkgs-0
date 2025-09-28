From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.biosppy: add missing peakutils
Date: Sun, 28 Sep 2025 19:01:06 +0000
Message-ID: <446967.patch.7684da6f5402@nixpkgs.nixlore.dev>
In-Reply-To: <446967@nixpkgs.nixlore.dev>
References: <446967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446967/commits/7684da6f5402451e90d1a75601a71e504e62d77c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/biosppy/default.nix        | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/biosppy/default.nix b/pkgs/development/python-modules/biosppy/default.nix
index 29d1968731ff..afb93e5f30df 100644
--- a/pkgs/development/python-modules/biosppy/default.nix
+++ b/pkgs/development/python-modules/biosppy/default.nix
@@ -1,22 +1,23 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  buildPythonPackage,
-  setuptools,
   bidict,
+  buildPythonPackage,
+  fetchFromGitHub,
   h5py,
+  joblib,
   matplotlib,
+  mock,
   numpy,
+  opencv-python,
+  peakutils,
+  pywavelets,
   scikit-learn,
   scipy,
+  setuptools,
   shortuuid,
   six,
-  joblib,
-  pywavelets,
-  mock,
   tkinter,
-  opencv-python,
 }:
 
 buildPythonPackage rec {
@@ -31,23 +32,22 @@ buildPythonPackage rec {
     hash = "sha256-R+3K8r+nzrCiZegxur/rf3/gDGhN9bVNMhlK94SHer0=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
-    opencv-python
     bidict
     h5py
+    joblib
     matplotlib
+    mock
     numpy
+    opencv-python
+    peakutils
+    pywavelets
     scikit-learn
     scipy
     shortuuid
     six
-    joblib
-    pywavelets
-    mock
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ tkinter ];
 
