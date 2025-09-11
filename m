From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] alkimia: migrate to by-name, refactor
Date: Thu, 11 Sep 2025 17:07:39 +0000
Message-ID: <442100.patch.0fe59a869b5e@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/0fe59a869b5ea820bc457cc5d591d5b3e55fe223
X-GitHub-Login: qweered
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
index 2b7ee0a96cd5..2d4eeda168fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12065,7 +12065,6 @@ with pkgs;
     llvmPackages = llvmPackages_18;
   };
 
-  alkimia = kdePackages.callPackage ../development/libraries/alkimia { };
   kmymoney = kdePackages.callPackage ../applications/office/kmymoney { };
 
   kotatogram-desktop =
