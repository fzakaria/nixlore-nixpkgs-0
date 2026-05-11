From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/43] cvise: migrate to by-name
Date: Mon, 11 May 2026 22:15:53 +0000
Message-ID: <519173.patch.b605cfe092db@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/b605cfe092dbf856b459f9daa6e67fe4edabd172
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvise/package.nix             | 100 ++++++++++++++++++
 pkgs/by-name/cv/cvise/unifdef.patch           |   9 ++
 pkgs/development/tools/misc/cvise/default.nix | 100 ------------------
 .../tools/misc/cvise/unifdef.patch            |   9 --
 pkgs/top-level/all-packages.nix               |   6 --
 5 files changed, 109 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/by-name/cv/cvise/package.nix
 create mode 100644 pkgs/by-name/cv/cvise/unifdef.patch
 delete mode 100644 pkgs/development/tools/misc/cvise/default.nix
 delete mode 100644 pkgs/development/tools/misc/cvise/unifdef.patch

diff --git a/pkgs/by-name/cv/cvise/package.nix b/pkgs/by-name/cv/cvise/package.nix
new file mode 100644
index 000000000000..4a77f5dee656
--- /dev/null
+++ b/pkgs/by-name/cv/cvise/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  clang-tools,
+  colordiff,
+  flex,
+  llvmPackages_20,
+  unifdef,
+  testers,
+  cvise,
+}:
+
+let
+  # cvise needs a port to latest llvm-21:
+  #   https://github.com/marxin/cvise/issues/340
+  inherit (llvmPackages_20) llvm libclang;
+
+in
+python3Packages.buildPythonApplication rec {
+  pname = "cvise";
+  version = "2.12.0";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "marxin";
+    repo = "cvise";
+    tag = "v${version}";
+    hash = "sha256-UaWOHjgTiSVvpKKw6VFAeRAYkYp4y0Dnamzr7yhH0vQ=";
+  };
+
+  patches = [
+    # Refer to unifdef by absolute path.
+    ./unifdef.patch
+  ];
+
+  postPatch = ''
+    # Avoid blanket -Werror to evade build failures on less
+    # tested compilers.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail " -Werror " " "
+
+    substituteInPlace cvise/utils/testing.py \
+      --replace-fail "'colordiff --version'" "'${colordiff}/bin/colordiff --version'" \
+      --replace-fail "'colordiff'" "'${colordiff}/bin/colordiff'"
+  '';
+
+  nativeBuildInputs = [
+    python3Packages.cmake
+    flex
+    llvm.dev
+  ];
+
+  buildInputs = [
+    libclang
+    llvm
+    llvm.dev
+    unifdef
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.chardet
+    python3Packages.pebble
+    python3Packages.psutil
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    unifdef
+  ];
+
+  cmakeFlags = [
+    # By default `cvise` looks it up in `llvm` bin directory. But
+    # `nixpkgs` moves it into a separate derivation.
+    "-DCLANG_FORMAT_PATH=${clang-tools}/bin/clang-format"
+  ];
+
+  disabledTests = [
+    # Needs gcc, fails when run noninteractively (without tty).
+    "test_simple_reduction"
+  ];
+
+  passthru = {
+    tests = {
+      # basic syntax check
+      help-output = testers.testVersion {
+        package = cvise;
+        command = "cvise --version";
+      };
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/marxin/cvise";
+    description = "Super-parallel Python port of C-Reduce";
+    license = lib.licenses.ncsa;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/cv/cvise/unifdef.patch b/pkgs/by-name/cv/cvise/unifdef.patch
new file mode 100644
index 000000000000..e584730d6146
--- /dev/null
+++ b/pkgs/by-name/cv/cvise/unifdef.patch
@@ -0,0 +1,9 @@
+--- a/cvise/utils/externalprograms.py
++++ b/cvise/utils/externalprograms.py
+@@ -43,5 +43,6 @@ def find_external_programs():
+ 
+     # Special case for clang-format
+     programs['clang-format'] = '@CLANG_FORMAT_PATH@'
++    programs['unifdef'] = '@UNIFDEF@'
+ 
+     return programs
diff --git a/pkgs/development/tools/misc/cvise/default.nix b/pkgs/development/tools/misc/cvise/default.nix
deleted file mode 100644
index 9c170e7c3ea9..000000000000
--- a/pkgs/development/tools/misc/cvise/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  clang-tools,
-  cmake,
-  colordiff,
-  flex,
-  libclang,
-  llvm,
-  unifdef,
-  chardet,
-  pebble,
-  psutil,
-  pytestCheckHook,
-  testers,
-  cvise,
-}:
-
-buildPythonApplication rec {
-  pname = "cvise";
-  version = "2.12.0";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "marxin";
-    repo = "cvise";
-    tag = "v${version}";
-    hash = "sha256-UaWOHjgTiSVvpKKw6VFAeRAYkYp4y0Dnamzr7yhH0vQ=";
-  };
-
-  patches = [
-    # Refer to unifdef by absolute path.
-    ./unifdef.patch
-  ];
-
-  postPatch = ''
-    # Avoid blanket -Werror to evade build failures on less
-    # tested compilers.
-    substituteInPlace CMakeLists.txt \
-      --replace-fail " -Werror " " "
-
-    substituteInPlace cvise/utils/testing.py \
-      --replace-fail "'colordiff --version'" "'${colordiff}/bin/colordiff --version'" \
-      --replace-fail "'colordiff'" "'${colordiff}/bin/colordiff'"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    flex
-    llvm.dev
-  ];
-
-  buildInputs = [
-    libclang
-    llvm
-    llvm.dev
-    unifdef
-  ];
-
-  propagatedBuildInputs = [
-    chardet
-    pebble
-    psutil
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    unifdef
-  ];
-
-  cmakeFlags = [
-    # By default `cvise` looks it up in `llvm` bin directory. But
-    # `nixpkgs` moves it into a separate derivation.
-    "-DCLANG_FORMAT_PATH=${clang-tools}/bin/clang-format"
-  ];
-
-  disabledTests = [
-    # Needs gcc, fails when run noninteractively (without tty).
-    "test_simple_reduction"
-  ];
-
-  passthru = {
-    tests = {
-      # basic syntax check
-      help-output = testers.testVersion {
-        package = cvise;
-        command = "cvise --version";
-      };
-    };
-  };
-
-  meta = {
-    homepage = "https://github.com/marxin/cvise";
-    description = "Super-parallel Python port of C-Reduce";
-    license = lib.licenses.ncsa;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/tools/misc/cvise/unifdef.patch b/pkgs/development/tools/misc/cvise/unifdef.patch
deleted file mode 100644
index e584730d6146..000000000000
--- a/pkgs/development/tools/misc/cvise/unifdef.patch
+++ /dev/null
@@ -1,9 +0,0 @@
---- a/cvise/utils/externalprograms.py
-+++ b/cvise/utils/externalprograms.py
-@@ -43,5 +43,6 @@ def find_external_programs():
- 
-     # Special case for clang-format
-     programs['clang-format'] = '@CLANG_FORMAT_PATH@'
-+    programs['unifdef'] = '@UNIFDEF@'
- 
-     return programs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f666e50e7b40..175fd198f657 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5452,12 +5452,6 @@ with pkgs;
 
   css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
 
-  cvise = python3Packages.callPackage ../development/tools/misc/cvise {
-    # cvise needs a port to latest llvm-21:
-    #   https://github.com/marxin/cvise/issues/340
-    inherit (llvmPackages_20) llvm libclang;
-  };
-
   daggerfall-unity-unfree = daggerfall-unity.override {
     pname = "daggerfall-unity-unfree";
     includeUnfree = true;
