From: "Warren Falk" <warren@warrenfalk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flet, python3Packages.flet-desktop: fix setuptools packaging
Date: Thu, 12 Feb 2026 15:06:52 +0000
Message-ID: <489813.patch.3631f260935d@nixpkgs.nixlore.dev>
In-Reply-To: <489813@nixpkgs.nixlore.dev>
References: <489813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489813/commits/3631f260935dd220784f62b21f10e84b749a4d9a
X-GitHub-Login: warrenfalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flet and flet-desktop switched to setuptools.build_meta upstream, but nixpkgs still used poetry-core, causing BackendUnavailable: Cannot import 'setuptools.build_meta'.

For flet, also add missing runtime/check inputs and stop clobbering version.py, which broke imports for v0.80.0.
For flet-desktop, pin version.py via substituteInPlace instead of leaving the CI placeholder empty.

Tested:
- nix build .#python3Packages.flet
- nix build .#python314Packages.flet
- nix build .#python3Packages.flet-desktop
- nix build .#python314Packages.flet-desktop
---
 .../python-modules/flet-desktop/default.nix   |  8 ++++--
 .../python-modules/flet/default.nix           | 25 +++++++++++--------
 2 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/flet-desktop/default.nix b/pkgs/development/python-modules/flet-desktop/default.nix
index 13d0a0d9b6a9..5de9233021f5 100644
--- a/pkgs/development/python-modules/flet-desktop/default.nix
+++ b/pkgs/development/python-modules/flet-desktop/default.nix
@@ -4,7 +4,7 @@
   flet-client-flutter,
 
   # build-system
-  poetry-core,
+  setuptools,
 
   flet,
 }:
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/sdk/python/packages/flet-desktop";
 
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
   dependencies = [ flet ];
 
@@ -25,6 +25,10 @@ buildPythonPackage rec {
       os.environ['FLET_VIEW_PATH'] = '${flet-client-flutter}/bin'
   '';
   postPatch = ''
+    # pin release version in packaged builds
+    substituteInPlace src/flet_desktop/version.py \
+      --replace-fail 'version = ""' 'version = "${version}"'
+
     echo "$_flet_setup_view" >> src/flet_desktop/__init__.py
   '';
 
diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index c7e2775fe153..ac2eccf51145 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -4,8 +4,9 @@
   flet-client-flutter,
 
   # build-system
-  poetry-core,
+  setuptools,
   pytestCheckHook,
+  pytest-asyncio,
 
   # propagates
   fastapi,
@@ -14,6 +15,7 @@
   packaging,
   qrcode,
   repath,
+  msgpack,
   cookiecutter,
   uvicorn,
   watchdog,
@@ -28,9 +30,13 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/sdk/python/packages/flet";
 
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+  pytestFlagsArray = [ "tests" ];
 
   makeWrapperArgs = [
     "--prefix"
@@ -39,19 +45,17 @@ buildPythonPackage rec {
     "$PYTHONPATH"
   ];
 
-  _flet_version = ''
-    version = "${version}"
-    def update_version():
-      pass
-  '';
   _flet_utils_pip = ''
     def install_flet_package(name: str):
       pass
   '';
 
   postPatch = ''
-     # nerf out nagging about pip
-    echo "$_flet_version" > src/flet/version.py
+    # pin release version in packaged builds
+    substituteInPlace src/flet/version.py \
+      --replace-fail 'flet_version = ""' 'flet_version = "${version}"'
+
+    # nerf out nagging about pip
     echo "$_flet_utils_pip" >> src/flet/utils/pip.py
   '';
 
@@ -65,6 +69,7 @@ buildPythonPackage rec {
     httpx
     packaging
     repath
+    msgpack
     qrcode
     cookiecutter
     fastapi
