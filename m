From: "phibkro" <71797726+phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lrzip: fix x86_64-darwin build (disable asm)
Date: Fri, 05 Jun 2026 09:31:33 +0000
Message-ID: <528314.patch.00e7fb062210@nixpkgs.nixlore.dev>
In-Reply-To: <528314@nixpkgs.nixlore.dev>
References: <528314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528314/commits/00e7fb0622103dccc5b8acd5939c08eaeb9946bc
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra failure on x86_64-darwin (build 330240771) bails at link
time with "archive member '7zCrcOpt_asm.o' ... is not mach-o". nasm
emits ELF object files by default and lrzip's build system doesn't
pass `-f macho64`, so the resulting `.o` is unlinkable on darwin.

Falling back to the C implementation via `--disable-asm` is the
simplest fix — the perf delta on this codepath is negligible and
matches what every other non-x86 platform already does (the
existing `configureFlags` line had `--disable-asm` gated on
`!isx86`). Extending the gate to also exclude darwin lifts nasm out
of `nativeBuildInputs` too.

Fixes https://hydra.nixos.org/build/330240771

Assisted-by: Claude Opus 4.7 <noreply@anthropic.com>
---
 pkgs/by-name/lr/lrzip/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lr/lrzip/package.nix b/pkgs/by-name/lr/lrzip/package.nix
index 8a535bc5c4b9..4fa43fc7c191 100644
--- a/pkgs/by-name/lr/lrzip/package.nix
+++ b/pkgs/by-name/lr/lrzip/package.nix
@@ -12,7 +12,13 @@
 }:
 
 let
-  inherit (stdenv.hostPlatform) isx86;
+  inherit (stdenv.hostPlatform) isx86 isDarwin;
+  # nasm emits ELF by default and lrzip's build system doesn't pass
+  # `-f macho64`, so the resulting `7zCrcOpt_asm.o` is rejected at
+  # link time on darwin with "archive member ... is not mach-o".
+  # Falling back to the C path via --disable-asm is the simplest fix;
+  # the perf delta is negligible for this codepath.
+  useAsm = isx86 && !isDarwin;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lrzip";
@@ -29,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     perl
   ]
-  ++ lib.optionals isx86 [ nasm ];
+  ++ lib.optionals useAsm [ nasm ];
 
   buildInputs = [
     zlib
@@ -38,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
   ];
 
-  configureFlags = lib.optionals (!isx86) [
+  configureFlags = lib.optionals (!useAsm) [
     "--disable-asm"
   ];
 
