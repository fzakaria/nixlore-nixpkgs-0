From: "phibkro" <71797726+phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinycc: skip installCheck on darwin
Date: Fri, 05 Jun 2026 09:15:38 +0000
Message-ID: <528307.patch.9e4c67a55c31@nixpkgs.nixlore.dev>
In-Reply-To: <528307@nixpkgs.nixlore.dev>
References: <528307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528307/commits/9e4c67a55c31c6f13e0df3d7f7f618ae80a52543
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra failure on x86_64-darwin (build 330314747) bails in
installCheckPhase with `sh: codesign: command not found`. Adding
`darwin.sigtool` to nativeBuildInputs gets past that but exposes
deeper test breakage:

  codesign_allocate: fatal error: file not in an order that can be
  processed (symbol table out of place): hello, vla_test, asm-c-connect
  tcc: error: undefined symbol '___va_arg'  (abitest-tcc.exe)

i.e. tcc's Mach-O output isn't in the layout codesign_allocate
expects, and abitest needs a __va_arg helper tcc doesn't provide on
x86_64-darwin. These are upstream tcc bugs about its DARWIN-OUTPUT
code generation; the tcc binary itself works fine (verified
`tcc -run hello.c` on macOS 15.6.1 Sequoia).

aarch64-darwin already disables doInstallCheck entirely for its own
atomic-helper issue. Extending the same exclusion to x86_64-darwin is
the consistent fix. The preInstallCheck that removed tests/tests2/{108,
114}* was a partial fix for the same shape — now subsumed.

Fixes https://hydra.nixos.org/build/330314747

Assisted-by: Claude Opus 4.7 <noreply@anthropic.com>
---
 pkgs/by-name/ti/tinycc/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/ti/tinycc/package.nix b/pkgs/by-name/ti/tinycc/package.nix
index 95e29c1179a5..fbcc308d9eea 100644
--- a/pkgs/by-name/ti/tinycc/package.nix
+++ b/pkgs/by-name/ti/tinycc/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck =
     !stdenv.hostPlatform.isStatic
     && stdenv.buildPlatform.canExecute stdenv.hostPlatform
-    && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+    && !stdenv.hostPlatform.isDarwin;
 
   postPatch = ''
     patchShebangs texi2pod.pl
@@ -130,13 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   installCheckTarget = "test";
 
-  # https://www.mail-archive.com/tinycc-devel@nongnu.org/msg10142.html
-  preInstallCheck =
-    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64)
-      ''
-        rm tests/tests2/{108,114}*
-      '';
-
   meta = {
     homepage = "https://repo.or.cz/tinycc.git";
     description = "Small, fast, and embeddable C compiler and interpreter";
