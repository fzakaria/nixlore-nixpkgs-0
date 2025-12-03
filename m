From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] httraqt: 1.4.9 -> 1.4.11, migrate to qt6
Date: Wed, 03 Dec 2025 23:54:34 +0000
Message-ID: <467648.patch.dd1b0219c8a9@nixpkgs.nixlore.dev>
In-Reply-To: <467648@nixpkgs.nixlore.dev>
References: <467648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467648/commits/dd1b0219c8a9c66d725010e6c39183466ba8562d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httraqt/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ht/httraqt/package.nix b/pkgs/by-name/ht/httraqt/package.nix
index 3d78d877600c..4accd79bbaf8 100644
--- a/pkgs/by-name/ht/httraqt/package.nix
+++ b/pkgs/by-name/ht/httraqt/package.nix
@@ -5,39 +5,39 @@
   cmake,
   pkg-config,
   httrack,
-  libsForQt5,
+  qt6Packages,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "httraqt";
-  version = "1.4.9";
+  version = "1.4.11";
 
   src = fetchurl {
     url = "mirror://sourceforge/httraqt/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    sha256 = "0pjxqnqchpbla4xiq4rklc06484n46cpahnjy03n9rghwwcad25b";
+    sha256 = "sha256-HfnUlJifpzWiP1rb+Kn3I/H6nYBeEB6cXVI5pu28K5E=";
   };
 
   buildInputs = [
     httrack
-    libsForQt5.qtbase
-    libsForQt5.qtmultimedia
+    qt6Packages.qtbase
+    qt6Packages.qtmultimedia
   ];
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    libsForQt5.wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
   ];
 
   prePatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6 FATAL_ERROR)" \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.8 FATAL_ERROR)" \
         "CMAKE_MINIMUM_REQUIRED(VERSION 3.10 FATAL_ERROR)" \
       --replace-fail "CMAKE_POLICY(SET CMP0003 OLD)" "" \
       --replace-fail "CMAKE_POLICY(SET CMP0015 OLD)" ""
 
-    substituteInPlace cmake/HTTRAQTFindHttrack.cmake \
+    substituteInPlace cmake/FindHttrack.cmake \
       --replace-fail /usr/include/httrack/ ${httrack}/include/httrack/
 
     substituteInPlace distribution/posix/CMakeLists.txt \
