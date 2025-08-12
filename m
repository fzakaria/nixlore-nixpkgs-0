From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.softlayer: migrate to writableTmpDirAsHomeHook
Date: Tue, 12 Aug 2025 22:56:58 +0000
Message-ID: <433225.patch.a0101c9e6ba9@nixpkgs.nixlore.dev>
In-Reply-To: <433225@nixpkgs.nixlore.dev>
References: <433225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433225/commits/a0101c9e6ba9024484194c8252d29ab81327d349
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/softlayer/default.nix         | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
index 3653b537faa5..b7aa2d542d8c 100644
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ b/pkgs/development/python-modules/softlayer/default.nix
@@ -22,6 +22,7 @@
   sphinx,
   testtools,
   tkinter,
+  writableTmpDirAsHomeHook,
   zeep,
 }:
 
@@ -37,13 +38,9 @@ buildPythonPackage rec {
     hash = "sha256-mlC4o39Ol1ALguc9KGpxB0M0vhWz4LG2uwhW8CBrVgg=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "rich"
-  ];
+  pythonRelaxDeps = [ "rich" ];
 
   dependencies = [
     click
@@ -63,15 +60,10 @@ buildPythonPackage rec {
     sphinx
     testtools
     tkinter
+    writableTmpDirAsHomeHook
     zeep
   ];
 
-  # Otherwise soap_tests.py will fail to create directory
-  # Permission denied: '/homeless-shelter'
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # SoftLayer.exceptions.TransportError: TransportError(0): ('Connection aborted.', ConnectionResetError(54, 'Connection reset by peer'))
     "tests/CLI/modules/hardware/hardware_basic_tests.py::HardwareCLITests"
