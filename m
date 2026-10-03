From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zz: fix static Linux build
Date: Sat, 03 Oct 2026 02:00:51 +0000
Message-ID: <569640.patch.569d41aa4798@nixpkgs.nixlore.dev>
In-Reply-To: <569640@nixpkgs.nixlore.dev>
References: <569640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569640/commits/569d41aa47988561d7dfb83219622ade3a3c1a17
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static Linux stdenvs inject -static into linker flags. This conflicts
with the Format7zF shared-library target under GCC 16 and makes the
linker select crtbeginT.o.

Skip Format7zF on static Linux targets. The standalone 7zz executable
remains available, while non-static targets continue to provide 7z.so.

Assisted-by: TraeCode (GPT-5)
---
 pkgs/by-name/_7/_7zz/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index 9cd7131f7724..89d06830040a 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -25,6 +25,8 @@
 }:
 
 let
+  # Format7zF is a shared library and cannot be built by static Linux toolchains.
+  buildFormat7zF = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic);
   makefile = "../../cmpl_${
     if stdenv.hostPlatform.isDarwin then
       "mac"
@@ -138,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = "cd CPP/7zip/Bundles/Alone2";
 
-  postBuild = ''
+  postBuild = lib.optionalString buildFormat7zF ''
     make $makeFlags -j $NIX_BUILD_CORES -C ../Format7zF -f ${makefile}
   '';
 
@@ -149,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm444 -t $out/share/doc/7zz ../../../../DOC/*.txt
 
     mkdir -p $lib/lib
-    install -Dm555 -t $lib/lib ../Format7zF/b/*/7z.*
+    ${lib.optionalString buildFormat7zF "install -Dm555 -t $lib/lib ../Format7zF/b/*/7z.*"}
 
     runHook postInstall
   '';
