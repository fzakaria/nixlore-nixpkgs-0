From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzakalwe: 1.0.0-unstable-2024-02-26 -> 1.0.0-unstable-2026-09-20
Date: Fri, 09 Oct 2026 04:05:57 +0000
Message-ID: <571978.patch.7f2d6a14caa5@nixpkgs.nixlore.dev>
In-Reply-To: <571978@nixpkgs.nixlore.dev>
References: <571978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571978/commits/7f2d6a14caa5923feefc761bab3a465d27724157
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/li/libzakalwe/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/li/libzakalwe/package.nix b/pkgs/by-name/li/libzakalwe/package.nix
index 6d7e3c427fb5..06214aef8282 100644
--- a/pkgs/by-name/li/libzakalwe/package.nix
+++ b/pkgs/by-name/li/libzakalwe/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libzakalwe";
-  version = "1.0.0-unstable-2024-02-26";
+  version = "1.0.0-unstable-2026-09-20";
 
   src = fetchFromGitLab {
     owner = "hors";
     repo = "libzakalwe";
-    rev = "c7eba014ba14dc6fa145f6e71e75cca2b65bbc8a";
-    hash = "sha256-2a30ztFnemCgGW/I5S6Dz4eC1Y6K2aV9dPvysvQtBxo=";
+    rev = "f40771d472d1a3846969678d893846a48c16b025";
+    hash = "sha256-E1X0mWvLsQuu9jo72IFx2VWTAcrjWtv+2EMhAdbxEv0=";
   };
 
   outputs = [
@@ -21,21 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  postPatch = ''
-    substituteInPlace Makefile.in \
-      --replace-fail 'libzakalwe.so' "libzakalwe${stdenv.hostPlatform.extensions.sharedLibrary}"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace Makefile.in \
-      --replace-fail '-soname' '-install_name'
-  '';
-
   strictDeps = true;
 
   enableParallelBuilding = true;
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
-
   # Darwin: Assertion failed at thread_util_test_0:52: tr != NULL
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && (!stdenv.hostPlatform.isDarwin);
 
