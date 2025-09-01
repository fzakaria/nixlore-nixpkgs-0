From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alkimia: migrate to by-name, refactor
Date: Mon, 01 Sep 2025 16:04:56 +0000
Message-ID: <439244.patch.e5853f842e7e@nixpkgs.nixlore.dev>
In-Reply-To: <439244@nixpkgs.nixlore.dev>
References: <439244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439244/commits/e5853f842e7e005efabab216f3100b2b2544a37f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alkimia/package.nix           | 64 +++++++++++++++++
 .../development/libraries/alkimia/default.nix | 68 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 64 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/al/alkimia/package.nix
 delete mode 100644 pkgs/development/libraries/alkimia/default.nix

diff --git a/pkgs/by-name/al/alkimia/package.nix b/pkgs/by-name/al/alkimia/package.nix
new file mode 100644
index 000000000000..6fff009eac5d
--- /dev/null
+++ b/pkgs/by-name/al/alkimia/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  doxygen,
+  graphviz,
+  mpir,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "alkimia";
+  version = "8.2.1";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "office";
+    repo = "alkimia";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v5DfnnzOMsoCXr074ydXxBIrSsnbex6G/OqF6psTvPs=";
+  };
+
+  cmakeFlags = [
+    "-DBUILD_WITH_QT6=1"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    graphviz
+  ]
+  ++ (with kdePackages; [
+    extra-cmake-modules
+    wrapQtAppsHook
+  ]);
+
+  # qtwebengine is not a mandatory dependency, but it adds some features
+  # we might need for alkimia's dependents. See:
+  # https://github.com/KDE/alkimia/blob/v8.1.2/CMakeLists.txt#L124
+  buildInputs = with kdePackages; [
+    qtbase
+    qtwebengine
+    libplasma
+    knewstuff
+    kpackage
+  ];
+
+  propagatedBuildInputs = [ mpir ];
+
+  meta = {
+    description = "Library used by KDE finance applications";
+    mainProgram = "onlinequoteseditor5";
+    longDescription = ''
+      Alkimia is the infrastructure for common storage and business
+      logic that will be used by all financial applications in KDE.
+
+      The target is to share financial related information over
+      application boundaries.
+    '';
+    license = lib.licenses.lgpl21Plus;
+    platforms = kdePackages.qtbase.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/alkimia/default.nix b/pkgs/development/libraries/alkimia/default.nix
deleted file mode 100644
index abcca04ee5ce..000000000000
--- a/pkgs/development/libraries/alkimia/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  extra-cmake-modules,
-  doxygen,
-  graphviz,
-  qtbase,
-  qtwebengine,
-  mpir,
-  libplasma,
-  knewstuff,
-  kpackage,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "alkimia";
-  version = "8.2.1";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "office";
-    repo = "alkimia";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-v5DfnnzOMsoCXr074ydXxBIrSsnbex6G/OqF6psTvPs=";
-  };
-
-  cmakeFlags = [
-    "-DBUILD_WITH_QT6=1"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    doxygen
-    graphviz
-    wrapQtAppsHook
-  ];
-
-  # qtwebengine is not a mandatory dependency, but it adds some features
-  # we might need for alkimia's dependents. See:
-  # https://github.com/KDE/alkimia/blob/v8.1.2/CMakeLists.txt#L124
-  buildInputs = [
-    qtbase
-    qtwebengine
-    libplasma
-    knewstuff
-    kpackage
-  ];
-
-  propagatedBuildInputs = [ mpir ];
-
-  meta = {
-    description = "Library used by KDE finance applications";
-    mainProgram = "onlinequoteseditor5";
-    longDescription = ''
-      Alkimia is the infrastructure for common storage and business
-      logic that will be used by all financial applications in KDE.
-
-      The target is to share financial related information over
-      application boundaries.
-    '';
-    license = lib.licenses.lgpl21Plus;
-    platforms = qtbase.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aadbbeac1b37..943d0e66d934 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12077,7 +12077,6 @@ with pkgs;
     llvmPackages = llvmPackages_18;
   };
 
-  alkimia = kdePackages.callPackage ../development/libraries/alkimia { };
   kmymoney = kdePackages.callPackage ../applications/office/kmymoney { };
 
   kotatogram-desktop =
