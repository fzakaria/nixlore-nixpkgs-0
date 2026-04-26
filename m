From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/44] okteta: 0.26.25 -> 0.26.25-unstable-2026-04-28, build with Qt6
Date: Sun, 26 Apr 2026 12:57:00 +0000
Message-ID: <513691.patch.058460efa4e4@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/058460efa4e4fab9502a4967785f2d546ceb23f8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/okteta/default.nix | 47 +++++++++++---------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 27 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/editors/okteta/default.nix b/pkgs/applications/editors/okteta/default.nix
index 9c5e90861df6..05336bb03039 100644
--- a/pkgs/applications/editors/okteta/default.nix
+++ b/pkgs/applications/editors/okteta/default.nix
@@ -1,50 +1,55 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
+  cmake,
   extra-cmake-modules,
-  kdoctools,
   wrapQtAppsHook,
-  qtscript,
-  kconfig,
-  kinit,
+  shared-mime-info,
+  xz,
+  qttools,
   karchive,
-  kcrash,
   kcmutils,
+  kconfig,
   kconfigwidgets,
+  kcrash,
   knewstuff,
   kparts,
-  qca-qt5,
-  shared-mime-info,
+  qca,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "okteta";
-  version = "0.26.25";
+  version = "0.26.25-unstable-2026-04-28";
 
-  src = fetchurl {
-    url = "mirror://kde/stable/okteta/${finalAttrs.version}/src/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-K+GJG/SYyzgDDKXbGtAixQJVfBwLj/asP9rIJUpbt2s=";
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "utilities";
+    repo = "okteta";
+    rev = "9ab055f50e7569c9a0bc401be4b5686dc1e61dcc";
+    hash = "sha256-1ih0kFS7opA5w1QyB7MQAOYFoSAUPKNM8fRi1G/mq2U=";
   };
 
   nativeBuildInputs = [
-    qtscript
+    cmake
     extra-cmake-modules
-    kdoctools
     wrapQtAppsHook
   ];
-  buildInputs = [ shared-mime-info ];
 
-  propagatedBuildInputs = [
-    kconfig
-    kinit
+  buildInputs = [
+    shared-mime-info
+    xz
+
+    qttools
+
+    karchive
     kcmutils
+    kconfig
     kconfigwidgets
+    kcrash
     knewstuff
     kparts
-    qca-qt5
-    karchive
-    kcrash
+    qca
   ];
 
   outputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1362cebb6d22..b08f79fff192 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9649,7 +9649,7 @@ with pkgs;
     ;
   k3s = k3s_1_35;
 
-  okteta = libsForQt5.callPackage ../applications/editors/okteta { };
+  okteta = kdePackages.callPackage ../applications/editors/okteta { };
 
   klayout = libsForQt5.callPackage ../applications/misc/klayout { };
 
