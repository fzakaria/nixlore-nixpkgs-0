From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] R: use replace-fail for substitutions
Date: Wed, 12 Aug 2026 22:46:26 +0000
Message-ID: <552051.patch.7fa5f841799b@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/7fa5f841799bfa29c26a781e179712d14dcaf8eb
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r/R/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index 70231a68e495..74a364fa494a 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -117,11 +117,11 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/NixOS/nixpkgs/issues/146131
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace configure \
-      --replace "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib" \
-      --replace "-install_name libRlapack.dylib" "-install_name $out/lib/R/lib/libRlapack.dylib" \
-      --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
+      --replace-fail "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib" \
+      --replace-fail "-install_name libRlapack.dylib" "-install_name $out/lib/R/lib/libRlapack.dylib" \
+      --replace-fail "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
     substituteInPlace tests/Examples/Makefile.in \
-      --replace "test-Examples: test-Examples-Base" "test-Examples:" # do not test the examples
+      --replace-fail "test-Examples: test-Examples-Base" "test-Examples:" # do not test the examples
   '';
 
   dontDisableStatic = static;
