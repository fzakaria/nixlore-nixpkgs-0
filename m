From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.flet{,-cli,-desktop,-web}: unbreak
Date: Sat, 11 Jul 2026 12:27:28 +0000
Message-ID: <540737.patch.796d9b532da6@nixpkgs.nixlore.dev>
In-Reply-To: <540737@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737/commits/796d9b532da6384e21324b3d31ce2868de873b5e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok Build (xAI Grok)
---
 .../python-modules/flet-cli/default.nix       | 33 ++++++--
 .../python-modules/flet-desktop/default.nix   | 26 ++++--
 .../python-modules/flet-web/default.nix       | 23 ++++--
 .../python-modules/flet/default.nix           | 81 ++++++++-----------
 4 files changed, 92 insertions(+), 71 deletions(-)

diff --git a/pkgs/development/python-modules/flet-cli/default.nix b/pkgs/development/python-modules/flet-cli/default.nix
index e3665998a44a..28e34e3e82c7 100644
--- a/pkgs/development/python-modules/flet-cli/default.nix
+++ b/pkgs/development/python-modules/flet-cli/default.nix
@@ -2,37 +2,52 @@
   lib,
   buildPythonPackage,
   flet-client-flutter,
+  pyprojectVersionPatchHook,
+  stdenv,
 
   # build-system
-  poetry-core,
+  setuptools,
 
+  binaryornot,
+  chardet,
+  cookiecutter,
   flet,
   flet-desktop,
   flet-web,
+  packaging,
   qrcode,
-  toml,
   watchdog,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flet-cli";
   inherit (flet-client-flutter) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/sdk/python/packages/flet-cli";
+  __structuredAttrs = true;
 
-  build-system = [ poetry-core ];
+  sourceRoot = "${finalAttrs.src.name}/sdk/python/packages/flet-cli";
+
+  # pyproject.toml is version = "0.1.0"; hook rewrites it to match the derivation.
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
 
   dependencies = [
+    binaryornot
+    chardet
+    cookiecutter
     flet
     flet-desktop
     flet-web
+    packaging
     qrcode
-    toml
     watchdog
   ];
 
   pythonRelaxDeps = [
+    "binaryornot"
+    "chardet"
     "qrcode"
     "watchdog"
   ];
@@ -55,11 +70,13 @@ buildPythonPackage rec {
   meta = {
     description = "Command-line interface tool for Flet, a framework for building interactive multi-platform applications using Python";
     homepage = "https://flet.dev/";
-    changelog = "https://github.com/flet-dev/flet/releases/tag/v${version}";
+    changelog = "https://github.com/flet-dev/flet/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
     ];
     mainProgram = "flet";
+    # Depends on the linux flet client, which vendors x86_64-only rive_native prebuilts.
+    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux;
   };
-}
+})
diff --git a/pkgs/development/python-modules/flet-desktop/default.nix b/pkgs/development/python-modules/flet-desktop/default.nix
index 61e340c61cfb..6da09ee188fe 100644
--- a/pkgs/development/python-modules/flet-desktop/default.nix
+++ b/pkgs/development/python-modules/flet-desktop/default.nix
@@ -2,41 +2,51 @@
   lib,
   buildPythonPackage,
   flet-client-flutter,
+  pyprojectVersionPatchHook,
+  stdenv,
 
   # build-system
-  poetry-core,
+  setuptools,
 
   flet,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flet-desktop";
   inherit (flet-client-flutter) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/sdk/python/packages/flet-desktop";
+  __structuredAttrs = true;
 
-  build-system = [ poetry-core ];
-
-  dependencies = [ flet ];
+  sourceRoot = "${finalAttrs.src.name}/sdk/python/packages/flet-desktop";
 
   _flet_setup_view = ''
     if 'FLET_VIEW_PATH' not in os.environ:
       os.environ['FLET_VIEW_PATH'] = '${flet-client-flutter}/bin'
   '';
+
   postPatch = ''
     echo "$_flet_setup_view" >> src/flet_desktop/__init__.py
   '';
 
+  # pyproject.toml is version = "0.1.0"; hook rewrites it to match the derivation.
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ flet ];
+
   pythonImportsCheck = [ "flet_desktop" ];
 
   meta = {
     description = "Compiled Flutter Flet desktop client";
     homepage = "https://flet.dev/";
-    changelog = "https://github.com/flet-dev/flet/releases/tag/v${version}";
+    changelog = "https://github.com/flet-dev/flet/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
     ];
+    # Depends on the linux flet client, which vendors x86_64-only rive_native prebuilts.
+    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux;
   };
-}
+})
diff --git a/pkgs/development/python-modules/flet-web/default.nix b/pkgs/development/python-modules/flet-web/default.nix
index f2e4583456f6..ee687239240d 100644
--- a/pkgs/development/python-modules/flet-web/default.nix
+++ b/pkgs/development/python-modules/flet-web/default.nix
@@ -2,9 +2,10 @@
   lib,
   buildPythonPackage,
   flet-client-flutter,
+  pyprojectVersionPatchHook,
 
   # build-system
-  poetry-core,
+  setuptools,
 
   flet,
   fastapi,
@@ -12,20 +13,26 @@
   python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flet-web";
   inherit (flet-client-flutter) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/sdk/python/packages/flet-web";
+  __structuredAttrs = true;
 
-  build-system = [ poetry-core ];
+  sourceRoot = "${finalAttrs.src.name}/sdk/python/packages/flet-web";
+
+  # pyproject.toml is version = "0.1.0"; hook rewrites it to match the derivation.
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
 
   dependencies = [
     flet
     fastapi
     uvicorn
-  ];
+  ]
+  ++ uvicorn.optional-dependencies.standard;
 
   pythonImportsCheck = [ "flet_web" ];
 
@@ -34,16 +41,16 @@ buildPythonPackage rec {
   };
 
   postInstall = ''
-    ln -s $web $out/${python.sitePackages}/flet_web/web
+    ln -s ${finalAttrs.web} $out/${python.sitePackages}/flet_web/web
   '';
 
   meta = {
     description = "Flet web client in Flutter";
     homepage = "https://flet.dev/";
-    changelog = "https://github.com/flet-dev/flet/releases/tag/v${version}";
+    changelog = "https://github.com/flet-dev/flet/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
     ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index cdf5e2e20934..d5be011cc361 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -2,98 +2,85 @@
   lib,
   buildPythonPackage,
   flet-client-flutter,
+  writeText,
+  pyprojectVersionPatchHook,
 
   # build-system
   setuptools,
 
   # dependencies
-  fastapi,
   httpx,
   msgpack,
   oauthlib,
-  packaging,
-  qrcode,
   repath,
-  cookiecutter,
-  uvicorn,
-  watchdog,
-  websocket-client,
-  websockets,
 
   # tests
-  numpy,
-  pillow,
   pytest-asyncio,
   pytestCheckHook,
-  scikit-image,
 }:
 
-buildPythonPackage rec {
+let
+  # Appended to upstream pip.py so the last definition of install_flet_package wins.
+  disableInstallFletPackage = writeText "flet-disable-pip.py" ''
+    def install_flet_package(name: str):
+        import warnings
+
+        warnings.warn(
+            f'install_flet_package({name!r}) is disabled in the nixpkgs build; '
+            f'install python3Packages."{name}" instead',
+            stacklevel=2,
+        )
+  '';
+in
+buildPythonPackage (finalAttrs: {
   pname = "flet";
   inherit (flet-client-flutter) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/sdk/python/packages/flet";
+  __structuredAttrs = true;
 
-  build-system = [ setuptools ];
+  sourceRoot = "${finalAttrs.src.name}/sdk/python/packages/flet";
 
-  makeWrapperArgs = [
-    "--prefix"
-    "PYTHONPATH"
-    ":"
-    "$PYTHONPATH"
-  ];
+  postPatch = ''
+    # Flutter SDK version used by packaging; set by CI on releases.
+    substituteInPlace src/flet/version.py \
+      --replace-fail 'flutter_version = ""' 'flutter_version = "3.41.7"'
 
-  _flet_version = ''
-    flet_version = "${version}"
-    def update_version():
-      pass
-  '';
-  _flet_utils_pip = ''
-    def install_flet_package(name: str):
-      pass
+    # Do not attempt pip/uv installs of companion packages under Nix.
+    cat ${disableInstallFletPackage} >> src/flet/utils/pip.py
   '';
 
-  postPatch = ''
-     # nerf out nagging about pip
-    echo "$_flet_version" > src/flet/version.py
-    echo "$_flet_utils_pip" >> src/flet/utils/pip.py
-  '';
+  # pyproject.toml is version = "0.1.0"; hook rewrites it to match the derivation.
+  # Runtime flet.version falls back to git / "0.1.0" unless CI-style version.py pins exist.
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
 
   dependencies = [
-    cookiecutter
-    fastapi
     httpx
     msgpack
     oauthlib
-    packaging
-    qrcode
     repath
-    uvicorn
-    watchdog
-    websocket-client
-    websockets
   ];
 
   nativeCheckInputs = [
-    numpy
-    pillow
     pytest-asyncio
     pytestCheckHook
-    scikit-image
   ];
 
+  # Unit tests only; integration_tests need the full monorepo + examples tree.
+  enabledTestPaths = [ "tests" ];
+
   pythonImportsCheck = [ "flet" ];
 
   meta = {
-    broken = true;
     description = "Framework that enables you to easily build realtime web, mobile, and desktop apps in Python";
     homepage = "https://flet.dev/";
-    changelog = "https://github.com/flet-dev/flet/releases/tag/v${version}";
+    changelog = "https://github.com/flet-dev/flet/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
     ];
     mainProgram = "flet";
   };
-}
+})
