From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.macfsevents: fix compilation under clang 16
Date: Tue, 14 Oct 2025 03:50:06 +0000
Message-ID: <451853.patch.69fc5836e0e9@nixpkgs.nixlore.dev>
In-Reply-To: <451853@nixpkgs.nixlore.dev>
References: <451853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451853/commits/69fc5836e0e92fcb904b8ea568e899b8d8a4b9f4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see  https://github.com/malthe/macfsevents/issues/49
---
 .../python-modules/macfsevents/default.nix       | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/macfsevents/default.nix b/pkgs/development/python-modules/macfsevents/default.nix
index b8b4a57ca15f..c64b7ed58c69 100644
--- a/pkgs/development/python-modules/macfsevents/default.nix
+++ b/pkgs/development/python-modules/macfsevents/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "macfsevents";
   version = "0.8.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "MacFSEvents";
@@ -17,17 +18,24 @@ buildPythonPackage rec {
 
   patches = [ ./fix-packaging.patch ];
 
+  build-system = [ setuptools ];
+
+  # PyEval_InitThreads is deprecated in Python 3.9, to be removed in Python 3.14
+  # and breaks the build under clang 16.
+  # https://github.com/malthe/macfsevents/issues/49
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
+
   # Some tests fail under nix build directory
   doCheck = false;
 
   pythonImportsCheck = [ "fsevents" ];
 
-  meta = with lib; {
+  meta = {
     description = "Thread-based interface to file system observation primitives";
     homepage = "https://github.com/malthe/macfsevents";
     changelog = "https://github.com/malthe/macfsevents/blob/${version}/CHANGES.rst";
-    license = licenses.bsd2;
+    license = lib.licenses.bsd2;
     maintainers = [ ];
-    platforms = platforms.darwin;
+    platforms = lib.platforms.darwin;
   };
 }
