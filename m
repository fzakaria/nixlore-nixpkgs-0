From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wt4: modernize
Date: Tue, 16 Jun 2026 09:50:39 +0000
Message-ID: <532262.patch.21405c843625@nixpkgs.nixlore.dev>
In-Reply-To: <532262@nixpkgs.nixlore.dev>
References: <532262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532262/commits/21405c843625deb11f20349304a8afd33247220b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 14 +++++++-------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index 689aff5f062d..a342c7603c94 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -6,7 +6,7 @@
   boost,
   pkg-config,
   doxygen,
-  qtbase,
+  qt5,
   libharu,
   pango,
   fcgi,
@@ -24,7 +24,7 @@
 
 let
   generic =
-    { version, sha256 }:
+    { version, hash }:
     stdenv.mkDerivation {
       pname = "wt";
       inherit version;
@@ -32,8 +32,8 @@ let
       src = fetchFromGitHub {
         owner = "emweb";
         repo = "wt";
-        rev = version;
-        inherit sha256;
+        tag = version;
+        inherit hash;
       };
 
       nativeBuildInputs = [
@@ -43,7 +43,7 @@ let
       buildInputs = [
         boost
         doxygen
-        qtbase
+        qt5.qtbase
         libharu
         pango
         fcgi
@@ -80,7 +80,7 @@ let
         homepage = "https://www.webtoolkit.eu/wt";
         description = "C++ library for developing web applications";
         platforms = lib.platforms.linux;
-        license = lib.licenses.gpl2;
+        license = lib.licenses.gpl2Only;
         maintainers = with lib.maintainers; [ juliendehos ];
       };
     };
@@ -88,6 +88,6 @@ in
 {
   wt4 = generic {
     version = "4.14.1";
-    sha256 = "sha256-9ABX6ZyZmiTjWskre4slbSVa/OHyvoLGANHtM04LBmY=";
+    hash = "sha256-9ABX6ZyZmiTjWskre4slbSVa/OHyvoLGANHtM04LBmY=";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73e7d6d3f0fc..5cda4ee9b424 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6801,7 +6801,7 @@ with pkgs;
   wlr-protocols = callPackage ../development/libraries/wlroots/protocols.nix { };
 
   wt = wt4;
-  inherit (libsForQt5.callPackage ../development/libraries/wt { })
+  inherit (callPackage ../development/libraries/wt { })
     wt4
     ;
 
