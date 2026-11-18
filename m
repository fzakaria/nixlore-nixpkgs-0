From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] graphest: use static libs from this package set
Date: Wed, 18 Nov 2026 21:53:17 +0000
Message-ID: <590091.patch.bad6d8f82187@nixpkgs.nixlore.dev>
In-Reply-To: <590091@nixpkgs.nixlore.dev>
References: <590091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590091/commits/bad6d8f82187904ec60c613c5546497396a8ffdc
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphest/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
index 94d8090096ed..8544769d0086 100644
--- a/pkgs/by-name/gr/graphest/package.nix
+++ b/pkgs/by-name/gr/graphest/package.nix
@@ -16,9 +16,10 @@
   nodejs,
   electron,
   gnum4,
-  pkgsStatic,
   blas,
   darwin,
+  flint,
+  fftwFloat,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -134,8 +135,11 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     # The dependencies of graphest-fftw-sys and graphest-arb-sys need to be static.
-    fftwFloatStatic = pkgsStatic.fftwFloat;
-    flintStatic = pkgsStatic.flint.override {
+    fftwFloatStatic = fftwFloat.override {
+      withStatic = true;
+    };
+    flintStatic = flint.override {
+      withStatic = true;
       withBlas = true; # Some functions used by Graphest require BLAS
     };
 
