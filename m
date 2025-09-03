From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bumps: use pyproject, add missing deps, unbreak
Date: Wed, 03 Sep 2025 20:29:11 +0000
Message-ID: <439969.patch.3f07b746d1e4@nixpkgs.nixlore.dev>
In-Reply-To: <439969@nixpkgs.nixlore.dev>
References: <439969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439969/commits/3f07b746d1e404dbe2808624157ae44c01a9cea3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bumps/default.nix          | 39 ++++++++++++++++++-
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bumps/default.nix b/pkgs/development/python-modules/bumps/default.nix
index c9ffdad6bb8f..7dc667b511ab 100644
--- a/pkgs/development/python-modules/bumps/default.nix
+++ b/pkgs/development/python-modules/bumps/default.nix
@@ -3,20 +3,55 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
+  setuptools,
+  versioningit,
+  numpy,
+  scipy,
+  h5py,
+  dill,
+  matplotlib,
+  blinker,
+  aiohttp,
+  python,
+  plotly,
+  python-socketio,
 }:
 
 buildPythonPackage rec {
   pname = "bumps";
   version = "1.0.2";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-YfnBA1rCD05B4XOS611qgi4ab3xKoYs108mwhj/I+sg=";
   };
 
+  pythonRemoveDeps = [
+    "mpld3" # not packaged
+  ];
+
+  build-system = [
+    setuptools
+    versioningit
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+    h5py
+    dill
+    matplotlib
+    blinker
+    aiohttp
+    python
+    plotly
+    python-socketio
+    # mpld3 # not packaged
+  ];
+
   # Module has no tests
   doCheck = false;
 
