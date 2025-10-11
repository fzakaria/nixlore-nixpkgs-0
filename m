From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sat, 11 Oct 2025 19:31:23 +0000
Message-ID: <451098.patch.253987b688a0@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/253987b688a0521b4372659673295946b50ecdff
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingus/package.nix | 80 ++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/pi/pingus/package.nix b/pkgs/by-name/pi/pingus/package.nix
index f47e64d08b7f..c32d98f0a738 100644
--- a/pkgs/by-name/pi/pingus/package.nix
+++ b/pkgs/by-name/pi/pingus/package.nix
@@ -1,55 +1,83 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitHub,
   cmake,
+  pkg-config,
+  makeWrapper,
+  libGL,
+  libGLU,
   SDL2,
   SDL2_image,
-  boost,
+  fmt,
+  gtest,
   libpng,
-  SDL2_mixer,
-  pkg-config,
-  libGLU,
-  libGL,
-  git,
-  jsoncpp,
+  libsigcxx,
+  argpp,
+  geomcpp,
+  logmich,
+  priocpp,
+  strutcpp,
+  tinycmmc,
+  tinygettext,
+  uitest,
+  wstsound,
+  xdgcpp,
 }:
+
 stdenv.mkDerivation {
   pname = "pingus";
-  version = "unstable-0.7.6.0.20191104";
+  version = "0.7.6-unstable-2025-07-21";
+
+  src = fetchFromGitHub {
+    owner = "Pingus";
+    repo = "pingus";
+    rev = "b0ceeeeb95428c73b1b81208211535c61acfc5d0";
+    sha256 = "sha256-jQYZM7VLqbl9/+QXyswEXdGmwOq/nxRzWARvcDqNM9M=";
+  };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    git
+    makeWrapper
   ];
+
   buildInputs = [
+    libGL
+    libGLU
     SDL2
     SDL2_image
-    boost
+    fmt
+    gtest
     libpng
-    SDL2_mixer
-    libGLU
-    libGL
-    jsoncpp
+    libsigcxx
+    argpp
+    geomcpp
+    logmich
+    priocpp
+    strutcpp
+    tinycmmc
+    tinygettext
+    uitest
+    wstsound
+    xdgcpp
+  ];
+
+  cmakeFlags = [
+    "-DWARNINGS=ON"
+    "-DWERROR=ON"
+    "-DBUILD_EXTRA=OFF"
+    "-DBUILD_TESTS=OFF"
   ];
-  src = fetchgit {
-    url = "https://gitlab.com/pingus/pingus/";
-    rev = "709546d9b9c4d6d5f45fc9112b45ac10c7f9417d";
-    sha256 = "11mmzk0766riaw5qyd1r5i7s7vczbbzfccm92bvgrm99iy1sj022";
-    fetchSubmodules = true;
-  };
 
-  postPatch = ''
-    # Fix missing gcc-13 headers
-    sed -e '1i #include <cstdint>' -i src/util/pathname.hpp
-  '';
+  doCheck = true;
 
   meta = {
     description = "Puzzle game with mechanics similar to Lemmings";
+    homepage = "https://pingus.seul.org/";
     mainProgram = "pingus";
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.raskin ];
+    maintainers = with lib.maintainers; [ raskin ];
     license = lib.licenses.gpl3;
   };
 }
