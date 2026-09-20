From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: name the cross compiler by path
Date: Sun, 20 Sep 2026 14:15:57 +0000
Message-ID: <565246.patch.144846fbf893@nixpkgs.nixlore.dev>
In-Reply-To: <565246@nixpkgs.nixlore.dev>
References: <565246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565246/commits/144846fbf89345050345d065806240e0f08199f0
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`crossCabalFlags` passes a bare program name to `--with-ghc`, leaving Cabal
to resolve it through `PATH`. When the build and host triples match -- under
`pkgsStatic` on darwin, for instance -- `ghc.targetPrefix` is empty and that
name is plain `ghc`, exactly what `nativeGhc` installs for building
`Setup.hs`. `stdenv` puts `nativeGhc` first on `PATH`, so the package set
compiles with it rather than with its own compiler.

`nativeGhc` is dynamic, so Cabal additionally builds components declaring
`TemplateHaskell` the dynamic way, which then fails on `.dyn_hi` files a
static package set never produces.

Assisted-by: Claude Code (claude-opus-5)
Co-authored-by: Lukas Epple <sternenseemann@systemli.org>
---
 pkgs/development/haskell-modules/generic-builder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0170af29fd30..c7d680c776af 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -341,8 +341,8 @@ let
   '';
 
   crossCabalFlags = [
-    "--with-ghc=${ghcCommand}"
-    "--with-ghc-pkg=${ghc.targetPrefix}ghc-pkg"
+    "--with-ghc=${lib.getExe' ghc ghcCommand}"
+    "--with-ghc-pkg=${lib.getExe' ghc "${ghc.targetPrefix}ghc-pkg"}"
     "--with-gcc=${cc}"
   ]
   ++ optionals stdenv.hasCC [
