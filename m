From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.packagekit-qt: 1.1.2 -> 1.1.3
Date: Thu, 31 Jul 2025 02:00:28 +0000
Message-ID: <429730.patch.6c206d964d3e@nixpkgs.nixlore.dev>
In-Reply-To: <429730@nixpkgs.nixlore.dev>
References: <429730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429730/commits/6c206d964d3e7e7219787f3eb2db5dc240f701b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/packagekit/qt.nix | 12 +++---------
 pkgs/top-level/qt5-packages.nix                 |  2 --
 2 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/package-management/packagekit/qt.nix b/pkgs/tools/package-management/packagekit/qt.nix
index 1cce9329b6f4..ff156cf8559b 100644
--- a/pkgs/tools/package-management/packagekit/qt.nix
+++ b/pkgs/tools/package-management/packagekit/qt.nix
@@ -1,6 +1,5 @@
 {
   stdenv,
-  lib,
   fetchFromGitHub,
   cmake,
   pkg-config,
@@ -8,18 +7,15 @@
   packagekit,
 }:
 
-let
-  isQt6 = lib.versions.major qttools.version == "6";
-in
 stdenv.mkDerivation rec {
   pname = "packagekit-qt";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "hughsie";
     repo = "PackageKit-Qt";
-    rev = "v${version}";
-    sha256 = "sha256-rLNeVjzIT18qUZgj6Qcf7E59CL4gx/ArYJfs9KHrqNs=";
+    tag = "v${version}";
+    hash = "sha256-ZHkOFPaOMLCectYKzQs9oQ70kv8APOdkjDRimHgld+c=";
   };
 
   buildInputs = [ packagekit ];
@@ -30,8 +26,6 @@ stdenv.mkDerivation rec {
     qttools
   ];
 
-  cmakeFlags = [ (lib.cmakeBool "BUILD_WITH_QT6" isQt6) ];
-
   dontWrapQtApps = true;
 
   meta = packagekit.meta // {
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 9200d884c129..f5f8871f8a86 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -129,8 +129,6 @@ makeScopeWithSplicing' {
 
         libopenshot = callPackage ../development/libraries/libopenshot { };
 
-        packagekit-qt = callPackage ../tools/package-management/packagekit/qt.nix { };
-
         libopenshot-audio = callPackage ../development/libraries/libopenshot-audio { };
 
         libqglviewer = callPackage ../development/libraries/libqglviewer { };
