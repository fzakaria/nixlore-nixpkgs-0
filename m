From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.esphome: use esptool from python-modules
Date: Wed, 01 Jul 2026 10:27:25 +0000
Message-ID: <537354.patch.4290100c70c0@nixpkgs.nixlore.dev>
In-Reply-To: <537354@nixpkgs.nixlore.dev>
References: <537354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537354/commits/4290100c70c0d86f244210cd9ceced889fbcdb05
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esphome/default.nix | 13 +++----------
 .../esp32-post-build-esptool-reference.patch        | 13 -------------
 2 files changed, 3 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/esphome/esp32-post-build-esptool-reference.patch

diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
index f091349d3a19..eb09b0a9a58b 100644
--- a/pkgs/development/python-modules/esphome/default.nix
+++ b/pkgs/development/python-modules/esphome/default.nix
@@ -84,11 +84,6 @@ buildPythonPackage (finalAttrs: {
   };
 
   patches = [
-    # Use the esptool executable directly in the ESP32 post build script, that
-    # gets executed by platformio. This is required, because platformio uses its
-    # own python environment through `python -m esptool` and then fails to find
-    # the esptool library.
-    ./esp32-post-build-esptool-reference.patch
     # Call the platformio binary directly instead of `python -m
     # esphome.platformio_runner`, which tries to import platformio as a Python
     # module.
@@ -110,7 +105,6 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = true;
 
   pythonRemoveDeps = [
-    "esptool"
     "platformio"
   ];
 
@@ -120,7 +114,7 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "wheel>=0.43,<0.48" "wheel"
   '';
 
-  # Remove esptool and platformio from requirements
+  # Remove platformio from requirements
   env.ESPHOME_USE_SUBPROCESS = "";
 
   dependencies = [
@@ -133,6 +127,7 @@ buildPythonPackage (finalAttrs: {
     cryptography
     esphome-dashboard
     esphome-glyphsets
+    esptool
     freetype-py
     icmplib
     jinja2
@@ -157,12 +152,10 @@ buildPythonPackage (finalAttrs: {
 
   makeWrapperArgs = [
     # platformio is used in esphome/platformio_api.py
-    # esptool is used in esphome/__main__.py
     # git is used in esphome/git.py
     "--prefix PATH : ${
       lib.makeBinPath [
         platformio
-        esptool
         git
       ]
     }"
@@ -221,7 +214,7 @@ buildPythonPackage (finalAttrs: {
     "test_clean_build_empty_cache_dir"
     "test_clean_all"
     "test_clean_all_partial_exists"
-    # tries to use esptool, which is wrapped in an fhsenv
+    # requires attached ESP at /dev/ttyUSB0
     "test_upload_using_esptool_passes_crystal_callback"
     "test_upload_using_esptool_path_conversion"
     "test_upload_using_esptool_skips_missing_extra_flash_images"
diff --git a/pkgs/development/python-modules/esphome/esp32-post-build-esptool-reference.patch b/pkgs/development/python-modules/esphome/esp32-post-build-esptool-reference.patch
deleted file mode 100644
index 6f323145e85f..000000000000
--- a/pkgs/development/python-modules/esphome/esp32-post-build-esptool-reference.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/esphome/components/esp32/post_build.py.script b/esphome/components/esp32/post_build.py.script
-index c99521423..e29821d7e 100644
---- a/esphome/components/esp32/post_build.py.script
-+++ b/esphome/components/esp32/post_build.py.script
-@@ -88,8 +88,6 @@ def merge_factory_bin(source, target, env):
-     output_path = firmware_path.with_suffix(".factory.bin")
-     python_exe = f'"{env.subst("$PYTHONEXE")}"'
-     cmd = [
--        python_exe,
--        "-m",
-         "esptool",
-         "--chip",
-         chip,
