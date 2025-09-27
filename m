From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.bumps: 1.0.2 -> 1.0.3
Date: Sat, 27 Sep 2025 18:50:56 +0000
Message-ID: <446733.patch.70e5cc7fdb44@nixpkgs.nixlore.dev>
In-Reply-To: <446733@nixpkgs.nixlore.dev>
References: <446733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446733/commits/70e5cc7fdb44059823eeb3391ae761be084d2b18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bumps/bumps/releases/tag/v1.0.3
---
 .../python-modules/bumps/default.nix          | 38 ++++++++++---------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/bumps/default.nix b/pkgs/development/python-modules/bumps/default.nix
index 7dc667b511ab..7546c5228d2b 100644
--- a/pkgs/development/python-modules/bumps/default.nix
+++ b/pkgs/development/python-modules/bumps/default.nix
@@ -1,32 +1,34 @@
 {
   lib,
+  aiohttp,
+  blinker,
   buildPythonPackage,
+  cloudpickle,
+  dill,
   fetchPypi,
-  pythonOlder,
-  setuptools,
-  versioningit,
-  numpy,
-  scipy,
   h5py,
-  dill,
   matplotlib,
-  blinker,
-  aiohttp,
-  python,
+  msgpack,
+  numpy,
   plotly,
   python-socketio,
+  python,
+  pythonOlder,
+  scipy,
+  setuptools,
+  versioningit,
 }:
 
 buildPythonPackage rec {
   pname = "bumps";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YfnBA1rCD05B4XOS611qgi4ab3xKoYs108mwhj/I+sg=";
+    hash = "sha256-O5GUoyDlB0X2Z/O3JprN3omoOBDIhv0xrKfUSHTgGpM=";
   };
 
   pythonRemoveDeps = [
@@ -39,16 +41,18 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    numpy
-    scipy
-    h5py
+    aiohttp
+    blinker
+    cloudpickle
     dill
+    h5py
     matplotlib
-    blinker
-    aiohttp
-    python
+    msgpack
+    numpy
     plotly
+    python
     python-socketio
+    scipy
     # mpld3 # not packaged
   ];
 
