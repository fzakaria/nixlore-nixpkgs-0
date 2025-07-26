From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktextaddons: migrate to by-name
Date: Sat, 26 Jul 2025 12:43:22 +0000
Message-ID: <428597.patch.8559510d8d2e@nixpkgs.nixlore.dev>
In-Reply-To: <428597@nixpkgs.nixlore.dev>
References: <428597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428597/commits/8559510d8d2e130edb86958cb56cf8ae746fb168
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ktextaddons: refactor for by-name
---
 pkgs/by-name/kt/ktextaddons/package.nix       | 40 ++++++++++++++++++
 .../libraries/ktextaddons/default.nix         | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 40 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/kt/ktextaddons/package.nix
 delete mode 100644 pkgs/development/libraries/ktextaddons/default.nix

diff --git a/pkgs/by-name/kt/ktextaddons/package.nix b/pkgs/by-name/kt/ktextaddons/package.nix
new file mode 100644
index 000000000000..ba772e95f50f
--- /dev/null
+++ b/pkgs/by-name/kt/ktextaddons/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  libsForQt5,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ktextaddons";
+  version = "1.3.2";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/ktextaddons/ktextaddons-${finalAttrs.version}.tar.xz";
+    hash = "sha256-mB7Hh2Ljrg8D2GxDyHCa1s6CVmg5DDkhwafEqtSqUeM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ (with libsForQt5; [
+    extra-cmake-modules
+    wrapQtAppsHook
+  ]);
+
+  buildInputs = with libsForQt5; [
+    karchive
+    kconfigwidgets
+    kcoreaddons
+    ki18n
+    kxmlgui
+    qtkeychain
+  ];
+
+  meta = {
+    description = "Various text handling addons for KDE applications";
+    homepage = "https://invent.kde.org/libraries/ktextaddons/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ];
+  };
+})
diff --git a/pkgs/development/libraries/ktextaddons/default.nix b/pkgs/development/libraries/ktextaddons/default.nix
deleted file mode 100644
index a0ce40842593..000000000000
--- a/pkgs/development/libraries/ktextaddons/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchurl,
-  cmake,
-  extra-cmake-modules,
-  karchive,
-  kconfigwidgets,
-  kcoreaddons,
-  ki18n,
-  kxmlgui,
-  qtkeychain,
-}:
-mkDerivation rec {
-  pname = "ktextaddons";
-  version = "1.3.2";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-mB7Hh2Ljrg8D2GxDyHCa1s6CVmg5DDkhwafEqtSqUeM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-  buildInputs = [
-    karchive
-    kconfigwidgets
-    kcoreaddons
-    ki18n
-    kxmlgui
-    qtkeychain
-  ];
-
-  meta = with lib; {
-    description = "Various text handling addons for KDE applications";
-    homepage = "https://invent.kde.org/libraries/ktextaddons/";
-    license = licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..a8b60395b183 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8459,8 +8459,6 @@ with pkgs;
   };
   libkrb5 = krb5; # TODO(de11n) Try to make krb5 reuse libkrb5 as a dependency
 
-  ktextaddons = libsForQt5.callPackage ../development/libraries/ktextaddons { };
-
   l-smash = callPackage ../development/libraries/l-smash {
     stdenv = gccStdenv;
   };
