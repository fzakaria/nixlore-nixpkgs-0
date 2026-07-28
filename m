From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.npe2: rename from napari-npe2; fix pname
Date: Tue, 28 Jul 2026 10:50:56 +0000
Message-ID: <546625.patch.d19a014cc31a@nixpkgs.nixlore.dev>
In-Reply-To: <546625@nixpkgs.nixlore.dev>
References: <546625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546625/commits/d19a014cc31a3b6f7e62cd21e150b53de88a36f6
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-npe2/default.nix    | 103 ------------------
 .../python-modules/napari/default.nix         |   4 +-
 .../python-modules/npe2/default.nix           | 103 ++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   4 +-
 5 files changed, 108 insertions(+), 107 deletions(-)
 delete mode 100644 pkgs/development/python-modules/napari-npe2/default.nix
 create mode 100644 pkgs/development/python-modules/npe2/default.nix

diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
deleted file mode 100644
index a5db48cec83d..000000000000
--- a/pkgs/development/python-modules/napari-npe2/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  hatchling,
-  hatch-vcs,
-
-  # dependencies
-  build,
-  platformdirs,
-  psygnal,
-  pydantic,
-  pydantic-extra-types,
-  pyyaml,
-  rich,
-  tomli,
-  tomli-w,
-  typer,
-
-  # tests
-  imagemagick,
-  jsonschema,
-  magicgui,
-  napari-plugin-engine,
-  numpy,
-  pytest-pretty,
-  pytestCheckHook,
-
-  # passthru
-  napari, # reverse dependency, for tests
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "napari-npe2";
-  version = "0.8.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "napari";
-    repo = "npe2";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-cR7hf5v+RgcENY3rSHnOB4E/TONVYvHKS5i3Kv1Sbuc=";
-  };
-
-  build-system = [
-    hatchling
-    hatch-vcs
-  ];
-
-  dependencies = [
-    build
-    platformdirs
-    psygnal
-    pydantic
-    pydantic-extra-types
-    pyyaml
-    rich
-    tomli
-    tomli-w
-    typer
-  ];
-
-  pythonImportsCheck = [ "npe2" ];
-
-  nativeCheckInputs = [
-    imagemagick
-    jsonschema
-    magicgui
-    napari-plugin-engine
-    numpy
-    pytest-pretty
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # Require internet connection
-    "test_cli_fetch"
-    "test_fetch_npe1_manifest_dock_widget_as_attribute"
-    "test_fetch_npe1_manifest_with_sample_data"
-    "test_fetch_npe2_manifest"
-    "test_get_manifest_from_wheel"
-    "test_get_pypi_url"
-
-    # No package or entry point found with name 'svg'
-    "test_cli_convert_svg"
-    "test_conversion"
-  ];
-
-  passthru.tests = {
-    inherit napari;
-  };
-
-  meta = {
-    description = "Plugin system for napari (the image visualizer)";
-    homepage = "https://github.com/napari/npe2";
-    changelog = "https://github.com/napari/npe2/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ SomeoneSerge ];
-    mainProgram = "npe2";
-  };
-})
diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index f8f4dcf6ab6f..5f422b22336f 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -21,7 +21,7 @@
   jsonschema,
   magicgui,
   napari-console,
-  napari-npe2,
+  npe2,
   napari-svg,
   pandas,
   pillow,
@@ -95,7 +95,7 @@ buildPythonPackage (finalAttrs: {
     jsonschema
     magicgui
     napari-console
-    napari-npe2
+    npe2
     napari-svg
     pandas
     pillow
diff --git a/pkgs/development/python-modules/npe2/default.nix b/pkgs/development/python-modules/npe2/default.nix
new file mode 100644
index 000000000000..6a7eb8a31bce
--- /dev/null
+++ b/pkgs/development/python-modules/npe2/default.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  build,
+  platformdirs,
+  psygnal,
+  pydantic,
+  pydantic-extra-types,
+  pyyaml,
+  rich,
+  tomli,
+  tomli-w,
+  typer,
+
+  # tests
+  imagemagick,
+  jsonschema,
+  magicgui,
+  napari-plugin-engine,
+  numpy,
+  pytest-pretty,
+  pytestCheckHook,
+
+  # passthru
+  napari, # reverse dependency, for tests
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "npe2";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "napari";
+    repo = "npe2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cR7hf5v+RgcENY3rSHnOB4E/TONVYvHKS5i3Kv1Sbuc=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    build
+    platformdirs
+    psygnal
+    pydantic
+    pydantic-extra-types
+    pyyaml
+    rich
+    tomli
+    tomli-w
+    typer
+  ];
+
+  pythonImportsCheck = [ "npe2" ];
+
+  nativeCheckInputs = [
+    imagemagick
+    jsonschema
+    magicgui
+    napari-plugin-engine
+    numpy
+    pytest-pretty
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require internet connection
+    "test_cli_fetch"
+    "test_fetch_npe1_manifest_dock_widget_as_attribute"
+    "test_fetch_npe1_manifest_with_sample_data"
+    "test_fetch_npe2_manifest"
+    "test_get_manifest_from_wheel"
+    "test_get_pypi_url"
+
+    # No package or entry point found with name 'svg'
+    "test_cli_convert_svg"
+    "test_conversion"
+  ];
+
+  passthru.tests = {
+    inherit napari;
+  };
+
+  meta = {
+    description = "Plugin system for napari (the image visualizer)";
+    homepage = "https://github.com/napari/npe2";
+    changelog = "https://github.com/napari/npe2/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+    mainProgram = "npe2";
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1a01040d400f..48d2ac583e47 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -405,6 +405,7 @@ mapAliases {
   multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
   mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
   mysql-connector = mysql-connector-python; # added 2026-06-21
+  napari-npe2 = warnAlias "napari-npe2 has been renamed to 'npe2'" npe2; # added 2026-07-28
   net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
   ninja-python = throw "'ninja-python' has been renamed to/replaced by 'ninja'"; # Converted to throw 2025-10-29
   nitpick = throw "'nitpick' has been removed because it was unmaintained upstream since 2017 and using python2"; # added 2025-08-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b5a87b09493..8b0c46576e50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11459,8 +11459,6 @@ self: super: with self; {
 
   napari-nifti = callPackage ../development/python-modules/napari-nifti { };
 
-  napari-npe2 = callPackage ../development/python-modules/napari-npe2 { };
-
   napari-plugin-engine = callPackage ../development/python-modules/napari-plugin-engine { };
 
   napari-svg = callPackage ../development/python-modules/napari-svg { };
@@ -11846,6 +11844,8 @@ self: super: with self; {
 
   nox = callPackage ../development/python-modules/nox { };
 
+  npe2 = callPackage ../development/python-modules/npe2 { };
+
   nplusone = callPackage ../development/python-modules/nplusone { };
 
   nptyping = callPackage ../development/python-modules/nptyping { };
