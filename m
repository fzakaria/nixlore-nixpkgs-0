From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] p4: 2024.1/2596294 -> 2025.2/2907753
Date: Tue, 24 Mar 2026 22:55:05 +0000
Message-ID: <503188.patch.6b2b7e995466@nixpkgs.nixlore.dev>
In-Reply-To: <503188@nixpkgs.nixlore.dev>
References: <503188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503188/commits/6b2b7e995466656281855530f4faaa169ca80f73
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p4/p4/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/p4/p4/package.nix b/pkgs/by-name/p4/p4/package.nix
index 1cf748539115..6ba8fa0d7e94 100644
--- a/pkgs/by-name/p4/p4/package.nix
+++ b/pkgs/by-name/p4/p4/package.nix
@@ -34,12 +34,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "p4";
-  version = "2024.1/2596294";
+  version = "2025.2/2907753";
 
   src = fetchurl {
     # Upstream replaces minor versions, so use archived URL.
-    url = "https://web.archive.org/web/20240526153453id_/https://ftp.perforce.com/perforce/r24.1/bin.tools/p4source.tgz";
-    hash = "sha256-6+DOJPeVzP4x0UsN9MlZRAyusapBTICX0BuyvVBQBC8=";
+    url = "https://web.archive.org/web/20260324235228/https://ftp.perforce.com/perforce/r25.2/bin.tools/p4source.tgz";
+    hash = "sha256-xcFaV2Enkc6DOuDhgdYjToWosXUyHjuBnTj2bgyYGAM=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-sMALLOC_OVERRIDE=no"
     "-sSSLINCDIR=${lib.getDev opensslStatic}/include"
     "-sSSLLIBDIR=${lib.getLib opensslStatic}/lib"
+    # jam doesn't provide a default OSPLAT except on x86_64-linux
+    "-sOSPLAT=${lib.toUpper stdenv.hostPlatform.linuxArch}"
   ]
   ++ lib.optionals stdenv.cc.isClang [
     "-sOSCOMP=clang"
@@ -75,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ "-sOSVER=26" ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-sOSVER=1013"
+    "-sOSVER=1100"
     "-sLIBC++DIR=${lib.getLib stdenv.cc.libcxx}/lib"
   ];
 
