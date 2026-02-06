From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tellico: migrate to by-name, modernize derivation
Date: Fri, 06 Feb 2026 15:06:24 +0000
Message-ID: <487645.patch.cb48e9f7aa96@nixpkgs.nixlore.dev>
In-Reply-To: <487645@nixpkgs.nixlore.dev>
References: <487645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487645/commits/cb48e9f7aa968e3bcfdb49610be9aaf99aea0111
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tellico/default.nix | 75 ----------------------
 pkgs/by-name/te/tellico/package.nix        | 62 ++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 62 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/misc/tellico/default.nix
 create mode 100644 pkgs/by-name/te/tellico/package.nix

diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
deleted file mode 100644
index 253493ca99ec..000000000000
--- a/pkgs/applications/misc/tellico/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  exempi,
-  extra-cmake-modules,
-  karchive,
-  kdoctools,
-  kfilemetadata,
-  kitemmodels,
-  knewstuff,
-  kxmlgui,
-  libcdio,
-  libkcddb,
-  libksane,
-  makeWrapper,
-  poppler,
-  qtcharts,
-  qtwebengine,
-  solid,
-  taglib,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tellico";
-  version = "4.1.4";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "office";
-    repo = "tellico";
-    rev = "v${version}";
-    hash = "sha256-eScAOd1da05fqXtbcz8oEJiObB7CUxiYReSrr3R7ybM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    kdoctools
-    makeWrapper
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    exempi
-    karchive
-    kfilemetadata
-    kitemmodels
-    knewstuff
-    kxmlgui
-    libcdio
-    libkcddb
-    libksane
-    poppler
-    qtcharts
-    qtwebengine
-    solid
-    taglib
-  ];
-
-  meta = {
-    description = "Collection management software, free and simple";
-    mainProgram = "tellico";
-    homepage = "https://tellico-project.org/";
-    license = with lib.licenses; [
-      gpl2Only
-      gpl3Only
-      lgpl2Only
-    ];
-    maintainers = with lib.maintainers; [ numkem ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/te/tellico/package.nix b/pkgs/by-name/te/tellico/package.nix
new file mode 100644
index 000000000000..8e8c05991055
--- /dev/null
+++ b/pkgs/by-name/te/tellico/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  exempi,
+  libcdio,
+  makeWrapper,
+  taglib,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tellico";
+  version = "4.1.4";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "office";
+    repo = "tellico";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eScAOd1da05fqXtbcz8oEJiObB7CUxiYReSrr3R7ybM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    kdePackages.kdoctools
+    makeWrapper
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    exempi
+    kdePackages.karchive
+    kdePackages.kfilemetadata
+    kdePackages.kitemmodels
+    kdePackages.knewstuff
+    kdePackages.kxmlgui
+    libcdio
+    kdePackages.libkcddb
+    kdePackages.libksane
+    kdePackages.poppler
+    kdePackages.qtcharts
+    kdePackages.qtwebengine
+    kdePackages.solid
+    taglib
+  ];
+
+  meta = {
+    description = "Collection management software, free and simple";
+    mainProgram = "tellico";
+    homepage = "https://tellico-project.org/";
+    license = with lib.licenses; [
+      gpl2Only
+      gpl3Only
+      lgpl2Only
+    ];
+    maintainers = with lib.maintainers; [ numkem ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index def965477c65..77e494af4b89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12788,8 +12788,6 @@ with pkgs;
     hasktags = haskellPackages.hasktags;
   };
 
-  tellico = kdePackages.callPackage ../applications/misc/tellico { };
-
   termpdfpy = python3Packages.callPackage ../applications/misc/termpdf.py { };
 
   inherit (callPackage ../applications/networking/cluster/terraform { })
