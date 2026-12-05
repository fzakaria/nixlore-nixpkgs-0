From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nix-ld: take the loader path from the expanded dynamic linker
Date: Sat, 05 Dec 2026 16:54:24 +0000
Message-ID: <598019.patch.459793615e31@nixpkgs.nixlore.dev>
In-Reply-To: <598019@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019/commits/459793615e31ff232080f605297fac9f3ea1baff
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-ld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-ld/package.nix b/pkgs/by-name/ni/nix-ld/package.nix
index e3c146a7bf2e..052a30819314 100644
--- a/pkgs/by-name/ni/nix-ld/package.nix
+++ b/pkgs/by-name/ni/nix-ld/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   preCheck = ''
-    export NIX_LD=${stdenv.cc.bintools.dynamicLinker}
+    export NIX_LD=$(< ${stdenv.cc.bintools}/nix-support/dynamic-linker)
   '';
 
   postInstall = ''
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     mkdir -p $out/nix-support
 
-    ldpath=/${stdenv.hostPlatform.libDir}/$(basename ${stdenv.cc.bintools.dynamicLinker})
+    ldpath=/${stdenv.hostPlatform.libDir}/$(basename "$(< ${stdenv.cc.bintools}/nix-support/dynamic-linker)")
     echo "$ldpath" > $out/nix-support/ldpath
     mkdir -p $out/lib/tmpfiles.d/
     cat > $out/lib/tmpfiles.d/nix-ld.conf <<EOF
