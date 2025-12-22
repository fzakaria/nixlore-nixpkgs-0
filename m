From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] zita-convolver: use sourceRoot
Date: Mon, 22 Dec 2025 03:00:46 +0000
Message-ID: <473151.patch.93a587b089bd@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/93a587b089bd709ba0fe561ed203cd879fc53f93
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7554837c8246cf92d731d858d0c852390b47aa52)
---
 pkgs/by-name/zi/zita-convolver/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zi/zita-convolver/package.nix b/pkgs/by-name/zi/zita-convolver/package.nix
index 8fb6faabfa63..6d820aa5038f 100644
--- a/pkgs/by-name/zi/zita-convolver/package.nix
+++ b/pkgs/by-name/zi/zita-convolver/package.nix
@@ -5,7 +5,7 @@
   fftwFloat,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zita-convolver";
   version = "4.0.3";
 
@@ -14,10 +14,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-f8a3sLcN6GMPV/8E/faqMYkJdUa7WqmQBrehH6kCJtc=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/source";
+
   buildInputs = [ fftwFloat ];
 
   patchPhase = ''
-    cd source
     sed -e "s@ldconfig@@" -i Makefile
   '';
 
@@ -28,7 +29,9 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     # create lib link for building apps
-    ln -s $out/lib/libzita-convolver.so.${version} $out/lib/libzita-convolver.so.${lib.versions.major version}
+    ln -s \
+     $out/lib/libzita-convolver.so.${finalAttrs.version} \
+     $out/lib/libzita-convolver.so.${lib.versions.major finalAttrs.version}
   '';
 
   meta = {
@@ -38,4 +41,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.linux;
   };
-}
+})
