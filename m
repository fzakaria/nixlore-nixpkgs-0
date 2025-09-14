From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: remove obsolete LTO fix
Date: Sun, 14 Sep 2025 07:49:47 +0000
Message-ID: <442839.patch.9e45a9407445@nixpkgs.nixlore.dev>
In-Reply-To: <442839@nixpkgs.nixlore.dev>
References: <442839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442839/commits/9e45a94074457b3b24cf9edfb3e125d8a5154dc6
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts https://github.com/NixOS/nixpkgs/pull/416177/commits/abc9b18038ae082c05ad2c0cbab1506fa2ec4d87, nixpkgs LLVM contains the fix for the original issue
---
 pkgs/by-name/de/deno/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 6f269129ec25..e91f9b30c58f 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -57,16 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     # Use patched nixpkgs libffi in order to fix https://github.com/libffi/libffi/pull/857
     tomlq -ti '.workspace.dependencies.libffi = { "version": .workspace.dependencies.libffi, "features": ["system"] }' Cargo.toml
-  ''
-  +
-    lib.optionalString
-      (stdenv.hostPlatform.isLinux || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64))
-      ''
-        # LTO crashes with the latest Rust + LLVM combination.
-        # https://github.com/rust-lang/rust/issues/141737
-        # TODO: remove this once LLVM is upgraded to 20.1.7
-        tomlq -ti '.profile.release.lto = false' Cargo.toml
-      '';
+  '';
 
   buildInputs = [
     libffi
