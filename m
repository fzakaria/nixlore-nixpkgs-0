From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.primer3-py: fix metadata name
Date: Thu, 13 Aug 2026 10:18:51 +0000
Message-ID: <552235.patch.c5033a792940@nixpkgs.nixlore.dev>
In-Reply-To: <552235@nixpkgs.nixlore.dev>
References: <552235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552235/commits/c5033a7929406232254c05f797e73eb6e7bb533d
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dnachisel/default.nix      |  4 +-
 .../python-modules/primer3-py/default.nix     | 61 +++++++++++++++++++
 .../python-modules/primer3/default.nix        | 61 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 65 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/development/python-modules/primer3-py/default.nix
 delete mode 100644 pkgs/development/python-modules/primer3/default.nix

diff --git a/pkgs/development/python-modules/dnachisel/default.nix b/pkgs/development/python-modules/dnachisel/default.nix
index c7eabbb2365b..623d520d9ad2 100644
--- a/pkgs/development/python-modules/dnachisel/default.nix
+++ b/pkgs/development/python-modules/dnachisel/default.nix
@@ -8,7 +8,7 @@
   genome-collector,
   matplotlib,
   numpy,
-  primer3,
+  primer3-py,
   proglog,
   pytestCheckHook,
   python-codon-tables,
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    primer3
+    primer3-py
     genome-collector
     matplotlib
     pytestCheckHook
diff --git a/pkgs/development/python-modules/primer3-py/default.nix b/pkgs/development/python-modules/primer3-py/default.nix
new file mode 100644
index 000000000000..3a8228698d47
--- /dev/null
+++ b/pkgs/development/python-modules/primer3-py/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  click,
+  cython,
+  distutils,
+  fetchFromGitHub,
+  gcc,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "primer3-py";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "libnano";
+    repo = "primer3-py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HL/kFpz5xvFDKgef2+AI/qjs2jakl00qfPSABYMGyrI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "Cython~=3.1.0" "cython"
+  '';
+
+  build-system = [
+    cython
+    distutils
+    setuptools
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gcc ];
+
+  nativeCheckInputs = [
+    click
+    pytestCheckHook
+  ];
+
+  # We are not sure why exactly this is need. It seems `pytestCheckHook`
+  # doesn't find extension modules installed in $out/${python.sitePackages},
+  # and the tests rely upon them. This was initially reported upstream at
+  # https://github.com/libnano/primer3-py/issues/120 and we investigate this
+  # downstream at: https://github.com/NixOS/nixpkgs/issues/255262.
+  preCheck = ''
+    python setup.py build_ext --inplace
+  '';
+
+  pythonImportsCheck = [ "primer3" ];
+
+  meta = {
+    description = "Oligo analysis and primer design";
+    homepage = "https://github.com/libnano/primer3-py";
+    changelog = "https://github.com/libnano/primer3-py/blob/${finalAttrs.src.tag}/CHANGES";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/development/python-modules/primer3/default.nix b/pkgs/development/python-modules/primer3/default.nix
deleted file mode 100644
index 6fd5dcf066fb..000000000000
--- a/pkgs/development/python-modules/primer3/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  click,
-  cython,
-  distutils,
-  fetchFromGitHub,
-  gcc,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "primer3";
-  version = "2.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "libnano";
-    repo = "primer3-py";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HL/kFpz5xvFDKgef2+AI/qjs2jakl00qfPSABYMGyrI=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "Cython~=3.1.0" "cython"
-  '';
-
-  build-system = [
-    cython
-    distutils
-    setuptools
-  ];
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gcc ];
-
-  nativeCheckInputs = [
-    click
-    pytestCheckHook
-  ];
-
-  # We are not sure why exactly this is need. It seems `pytestCheckHook`
-  # doesn't find extension modules installed in $out/${python.sitePackages},
-  # and the tests rely upon them. This was initially reported upstream at
-  # https://github.com/libnano/primer3-py/issues/120 and we investigate this
-  # downstream at: https://github.com/NixOS/nixpkgs/issues/255262.
-  preCheck = ''
-    python setup.py build_ext --inplace
-  '';
-
-  pythonImportsCheck = [ "primer3" ];
-
-  meta = {
-    description = "Oligo analysis and primer design";
-    homepage = "https://github.com/libnano/primer3-py";
-    changelog = "https://github.com/libnano/primer3-py/blob/${finalAttrs.src.tag}/CHANGES";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 46a3613e376e..5c285490a500 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -471,6 +471,7 @@ mapAliases {
   postgrest-py = postgrest; # added 2025-08-29
   powerlineMemSegment = throw "'powerlineMemSegment' has been renamed to/replaced by 'powerline-mem-segment'"; # Converted to throw 2025-10-29
   prayer-times-calculator = throw "'prayer-times-calculator' has been renamed to/replaced by 'prayer-times-calculator-offline'"; # Converted to throw 2025-10-29
+  primer3 = primer3-py; # Added 2026-08-13
   prometheus_client = throw "'prometheus_client' has been renamed to/replaced by 'prometheus-client'"; # Converted to throw 2025-10-29
   prompt_toolkit = throw "'prompt_toolkit' has been renamed to/replaced by 'prompt-toolkit'"; # Converted to throw 2025-10-29
   protonup = throw "'protonup' has been renamed to/replaced by 'protonup-ng'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0f1a6e4fe78..9f8c40314bef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13698,7 +13698,7 @@ self: super: with self; {
 
   primepy = callPackage ../development/python-modules/primepy { };
 
-  primer3 = callPackage ../development/python-modules/primer3 { };
+  primer3-py = callPackage ../development/python-modules/primer3-py { };
 
   primp = callPackage ../development/python-modules/primp { };
 
