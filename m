From: "Daniel Firth" <dan.firth@horizon-haskell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odamex: 0.9.5 -> 11.1.1
Date: Fri, 31 Oct 2025 11:19:11 +0000
Message-ID: <457213.patch.4557f56daf79@nixpkgs.nixlore.dev>
In-Reply-To: <457213@nixpkgs.nixlore.dev>
References: <457213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457213/commits/4557f56daf79b033b33a9de8440bcfca52d04249
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odamex/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index bdd7e84f33e2..29c7f37719ea 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -3,21 +3,25 @@
   stdenv,
   fetchurl,
   cmake,
+  alsa-lib,
+  fltk,
   pkg-config,
   makeWrapper,
+  libdwarf,
   SDL,
   SDL_mixer,
   SDL_net,
   wxGTK32,
+  zstd,
 }:
 
 stdenv.mkDerivation rec {
   pname = "odamex";
-  version = "0.9.5";
+  version = "11.1.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.bz2";
-    sha256 = "sha256-WBqO5fWzemw1kYlY192v0nnZkbIEVuWmjWYMy+1ODPQ=";
+    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.gz";
+    sha256 = "sha256-DEM0JcA4u4s5OqkPNNcLIf2nLV+M/KHCVI/pSFEfYWA=";
   };
 
   nativeBuildInputs = [
@@ -27,12 +31,25 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    alsa-lib
+    fltk
+    libdwarf
     SDL
     SDL_mixer
     SDL_net
     wxGTK32
+    zstd
   ];
 
+  cmakeFlags = [
+    "-DUSE_EXTERNAL_LIBDWARF=ON"
+  ];
+
+  postPatch = ''
+    substituteInPlace libraries/cpptrace-lib.cmake \
+      --replace '"-DCPPTRACE_USE_EXTERNAL_LIBDWARF=''${USE_EXTERNAL_LIBDWARF}"' '"-DCPPTRACE_USE_EXTERNAL_LIBDWARF=''${USE_EXTERNAL_LIBDWARF}" "-DCPPTRACE_FIND_LIBDWARF_WITH_PKGCONFIG=ON"'
+  '';
+
   installPhase = ''
     runHook preInstall
   ''
