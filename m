From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python314Packages.openslide-python: rename from openslide; fix pname
Date: Sat, 02 May 2026 12:16:05 +0000
Message-ID: <515858.patch.5cd765210e96@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/5cd765210e96c75d8b4d2011c18e8dfbc1cb4a84
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openslide-python/default.nix              | 45 +++++++++++++++++++
 .../python-modules/openslide/default.nix      | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 49 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/development/python-modules/openslide-python/default.nix
 delete mode 100644 pkgs/development/python-modules/openslide/default.nix

diff --git a/pkgs/development/python-modules/openslide-python/default.nix b/pkgs/development/python-modules/openslide-python/default.nix
new file mode 100644
index 000000000000..2d358928f580
--- /dev/null
+++ b/pkgs/development/python-modules/openslide-python/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  openslide,
+  pillow,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "openslide-python";
+  version = "1.4.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openslide";
+    repo = "openslide-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uo1jcfxbx9v9vNQGnzAhO4N/QKQycMh5y4ICWstnZA0=";
+  };
+
+  postPatch = ''
+    substituteInPlace openslide/lowlevel.py \
+      --replace-fail "return cdll.LoadLibrary(names[0])" "return cdll.LoadLibrary(f'${lib.getLib openslide}/lib/{names[0]}')"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pillow ];
+
+  pythonImportsCheck = [ "openslide" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = "rm -rf openslide/";
+
+  meta = {
+    description = "Python bindings to the OpenSlide library for reading whole-slide microscopy images";
+    homepage = "https://github.com/openslide/openslide-python";
+    changelog = "https://github.com/openslide/openslide-python/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+})
diff --git a/pkgs/development/python-modules/openslide/default.nix b/pkgs/development/python-modules/openslide/default.nix
deleted file mode 100644
index 72a60b005b7d..000000000000
--- a/pkgs/development/python-modules/openslide/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  openslide,
-  pillow,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "openslide";
-  version = "1.4.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "openslide";
-    repo = "openslide-python";
-    tag = "v${version}";
-    hash = "sha256-uo1jcfxbx9v9vNQGnzAhO4N/QKQycMh5y4ICWstnZA0=";
-  };
-
-  postPatch = ''
-    substituteInPlace openslide/lowlevel.py \
-      --replace-fail "return cdll.LoadLibrary(names[0])" "return cdll.LoadLibrary(f'${lib.getLib openslide}/lib/{names[0]}')"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pillow ];
-
-  pythonImportsCheck = [ "openslide" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = "rm -rf openslide/";
-
-  meta = {
-    description = "Python bindings to the OpenSlide library for reading whole-slide microscopy images";
-    homepage = "https://github.com/openslide/openslide-python";
-    changelog = "https://github.com/openslide/openslide-python/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ bcdarwin ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9acfb88d0ab8..4bbf2406545a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -494,6 +494,7 @@ mapAliases {
   openbabel-bindings = openbabel; # added 2025-09-17
   openccu-loom-types = throw "'openccu-loom-types' was removed because its content now ships inside 'openccu-loom-client'"; # added 2026-09-06
   opencensus-ext-azure = throw "'opencensus-ext-azure' was removed because it was broken and archived upstream."; # added 2026-10-30
+  openslide = openslide-python; # added 2026-10-01;
   opsdroid_get_image_size = throw "'opsdroid_get_image_size' has been renamed to/replaced by 'opsdroid-get-image-size'"; # Converted to throw 2025-10-29
   orange3 = throw "'orange3' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
   orange-canvas-core = throw "'orange-canvas-core' has been removed as it was unmaintained and unused outside orange3"; # Added 2026-02-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4de9adfa4252..1eaaf0978c12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12854,7 +12854,9 @@ self: super: with self; {
 
   opensimplex = callPackage ../development/python-modules/opensimplex { };
 
-  openslide = callPackage ../development/python-modules/openslide { inherit (pkgs) openslide; };
+  openslide-python = callPackage ../development/python-modules/openslide-python {
+    inherit (pkgs) openslide;
+  };
 
   openstackdocstheme = callPackage ../development/python-modules/openstackdocstheme { };
 
