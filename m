From: "marcg" <marcgrec@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.raylib: rename from raylib-python-cffi
Date: Mon, 07 Sep 2026 08:42:26 +0000
Message-ID: <560806.patch.220531eee4d9@nixpkgs.nixlore.dev>
In-Reply-To: <560806@nixpkgs.nixlore.dev>
References: <560806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560806/commits/220531eee4d953078ca78c25d648ae351162d800
X-GitHub-Login: marcg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is raylib.
---
 .../raylib-python-cffi/default.nix            | 63 -------------------
 .../raylib-python-cffi/passthru-tests.nix     | 27 --------
 .../use-direct-pkg-config-name.patch          | 13 ----
 .../python-modules/raylib/default.nix         | 63 +++++++++++++++++++
 .../python-modules/raylib/passthru-tests.nix  | 27 ++++++++
 .../raylib/use-direct-pkg-config-name.patch   | 13 ++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 8 files changed, 105 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/development/python-modules/raylib-python-cffi/default.nix
 delete mode 100644 pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
 delete mode 100644 pkgs/development/python-modules/raylib-python-cffi/use-direct-pkg-config-name.patch
 create mode 100644 pkgs/development/python-modules/raylib/default.nix
 create mode 100644 pkgs/development/python-modules/raylib/passthru-tests.nix
 create mode 100644 pkgs/development/python-modules/raylib/use-direct-pkg-config-name.patch

diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
deleted file mode 100644
index 659109475bec..000000000000
--- a/pkgs/development/python-modules/raylib-python-cffi/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  gcc,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  cffi,
-  pkg-config,
-  glfw3,
-  libffi,
-  raylib,
-  physac,
-  raygui,
-  lib,
-  writers,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "raylib-python-cffi";
-  version = "6.0.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "electronstudio";
-    repo = "raylib-python-cffi";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-9eN3H62gYDloMHbJbTFiO3acif3GJuTkk4CWltzBOXg=";
-  };
-
-  build-system = [ setuptools ];
-  dependencies = [ cffi ];
-
-  patches = [ ./use-direct-pkg-config-name.patch ];
-
-  buildInputs = [
-    glfw3
-    libffi
-    raylib
-    physac
-    raygui
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gcc
-  ];
-
-  # tests require a graphic environment
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyray" ];
-
-  passthru.tests = import ./passthru-tests.nix {
-    inherit writers;
-    raylib-python-cffi = finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Python CFFI bindings for Raylib";
-    homepage = "https://electronstudio.github.io/raylib-python-cffi";
-    license = lib.licenses.epl20;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-  };
-})
diff --git a/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix b/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
deleted file mode 100644
index 20934ec45ad4..000000000000
--- a/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  raylib-python-cffi,
-  writers,
-}:
-let
-  src = raylib-python-cffi.src;
-  writeTest =
-    name: path:
-    writers.writePython3Bin name {
-      libraries = [ raylib-python-cffi ];
-      doCheck = false;
-    } (builtins.readFile (src + path));
-
-in
-{
-  basic_shapes = writeTest "basic_shapes" "/examples/shapes/shapes_basic_shapes.py";
-
-  cffi_binding =
-    (writeTest "cffi_binding" "/tests/test_static_with_only_api_from_dynamic.py").overrideAttrs
-      (prev: {
-        buildCommand = prev.buildCommand + ''
-          substituteInPlace $out/bin/cffi_binding \
-            --replace-fail "examples/models/resources/heightmap.png" \
-              "${src}/examples/models/resources/heightmap.png"
-        '';
-      });
-}
diff --git a/pkgs/development/python-modules/raylib-python-cffi/use-direct-pkg-config-name.patch b/pkgs/development/python-modules/raylib-python-cffi/use-direct-pkg-config-name.patch
deleted file mode 100644
index de3c7f5c6938..000000000000
--- a/pkgs/development/python-modules/raylib-python-cffi/use-direct-pkg-config-name.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/raylib/build.py b/raylib/build.py
-index d6d0823..af2b274 100644
---- a/raylib/build.py
-+++ b/raylib/build.py
-@@ -68,7 +68,7 @@ def check_sdl_pkgconfig_installed():
- 
- def get_the_include_path_from_pkgconfig(libname):
-     return subprocess.run(
--        ['pkg-config', '--variable=includedir', os.environ.get("PKG_CONFIG_LIB_" + libname, 'raylib')], text=True,
-+        ['pkg-config', '--variable=includedir', libname], text=True,
-         stdout=subprocess.PIPE).stdout.strip()
- 
- 
diff --git a/pkgs/development/python-modules/raylib/default.nix b/pkgs/development/python-modules/raylib/default.nix
new file mode 100644
index 000000000000..8ff9fd08e3d4
--- /dev/null
+++ b/pkgs/development/python-modules/raylib/default.nix
@@ -0,0 +1,63 @@
+{
+  gcc,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cffi,
+  pkg-config,
+  glfw3,
+  libffi,
+  raylib,
+  physac,
+  raygui,
+  lib,
+  writers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "raylib";
+  version = "6.0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "electronstudio";
+    repo = "raylib-python-cffi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9eN3H62gYDloMHbJbTFiO3acif3GJuTkk4CWltzBOXg=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [ cffi ];
+
+  patches = [ ./use-direct-pkg-config-name.patch ];
+
+  buildInputs = [
+    glfw3
+    libffi
+    raylib
+    physac
+    raygui
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gcc
+  ];
+
+  # tests require a graphic environment
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyray" ];
+
+  passthru.tests = import ./passthru-tests.nix {
+    inherit writers;
+    raylib = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Python CFFI bindings for Raylib";
+    homepage = "https://electronstudio.github.io/raylib-python-cffi";
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
diff --git a/pkgs/development/python-modules/raylib/passthru-tests.nix b/pkgs/development/python-modules/raylib/passthru-tests.nix
new file mode 100644
index 000000000000..01a859e2f070
--- /dev/null
+++ b/pkgs/development/python-modules/raylib/passthru-tests.nix
@@ -0,0 +1,27 @@
+{
+  raylib,
+  writers,
+}:
+let
+  src = raylib.src;
+  writeTest =
+    name: path:
+    writers.writePython3Bin name {
+      libraries = [ raylib ];
+      doCheck = false;
+    } (builtins.readFile (src + path));
+
+in
+{
+  basic_shapes = writeTest "basic_shapes" "/examples/shapes/shapes_basic_shapes.py";
+
+  cffi_binding =
+    (writeTest "cffi_binding" "/tests/test_static_with_only_api_from_dynamic.py").overrideAttrs
+      (prev: {
+        buildCommand = prev.buildCommand + ''
+          substituteInPlace $out/bin/cffi_binding \
+            --replace-fail "examples/models/resources/heightmap.png" \
+              "${src}/examples/models/resources/heightmap.png"
+        '';
+      });
+}
diff --git a/pkgs/development/python-modules/raylib/use-direct-pkg-config-name.patch b/pkgs/development/python-modules/raylib/use-direct-pkg-config-name.patch
new file mode 100644
index 000000000000..de3c7f5c6938
--- /dev/null
+++ b/pkgs/development/python-modules/raylib/use-direct-pkg-config-name.patch
@@ -0,0 +1,13 @@
+diff --git a/raylib/build.py b/raylib/build.py
+index d6d0823..af2b274 100644
+--- a/raylib/build.py
++++ b/raylib/build.py
+@@ -68,7 +68,7 @@ def check_sdl_pkgconfig_installed():
+ 
+ def get_the_include_path_from_pkgconfig(libname):
+     return subprocess.run(
+-        ['pkg-config', '--variable=includedir', os.environ.get("PKG_CONFIG_LIB_" + libname, 'raylib')], text=True,
++        ['pkg-config', '--variable=includedir', libname], text=True,
+         stdout=subprocess.PIPE).stdout.strip()
+ 
+ 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5afbf7876efd..d50b7912c90e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -651,6 +651,7 @@ mapAliases {
   radicale_infcloud = throw "'radicale_infcloud' has been renamed to/replaced by 'radicale-infcloud'"; # Converted to throw 2025-10-29
   radio_beam = throw "'radio_beam' has been renamed to/replaced by 'radio-beam'"; # Converted to throw 2025-10-29
   random-user-agent = throw "random-user-agent has been removed as it was abandoned upstream in 2018; use fake-useragent instead"; # Added 2025-10-17
+  raylib-python-cffi = raylib; # added 2026-09-07
   readme_renderer = throw "'readme_renderer' has been renamed to/replaced by 'readme-renderer'"; # Converted to throw 2025-10-29
   readthedocs-sphinx-ext = throw "'readthedocs-sphinx-ext' has been removed because it was archived upstream."; # added 2025-12-03
   recursivePthLoader = throw "'recursivePthLoader' has been renamed to/replaced by 'recursive-pth-loader'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28bc163dd195..5310ca819a90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17765,7 +17765,7 @@ self: super: with self; {
 
   ray = callPackage ../development/python-modules/ray { };
 
-  raylib-python-cffi = callPackage ../development/python-modules/raylib-python-cffi { };
+  raylib = callPackage ../development/python-modules/raylib { inherit (pkgs) raylib; };
 
   razdel = callPackage ../development/python-modules/razdel { };
 
