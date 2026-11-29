From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x11basic: pin C17 instead of gcc 13
Date: Sun, 29 Nov 2026 04:31:59 +0000
Message-ID: <594883.patch.73f2e1251cfe@nixpkgs.nixlore.dev>
In-Reply-To: <594883@nixpkgs.nixlore.dev>
References: <594883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594883/commits/73f2e1251cfedf81ae89f8ce96b0871f2d06c980
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pinning the compiler version is rarely the best solution. it makes it
much harder to remove old compiler versions down the line, and the
desired behavior can often be replicated via compiler flags—in this
case, changing the standard version. accordingly, do so here.

Fixes: f4712c47ad56ad5d1a48f0908c5c857d7bb29e69
---
 pkgs/by-name/x1/x11basic/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x1/x11basic/package.nix b/pkgs/by-name/x1/x11basic/package.nix
index 7631fdf96a8d..2b1533f9d4f8 100644
--- a/pkgs/by-name/x1/x11basic/package.nix
+++ b/pkgs/by-name/x1/x11basic/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  gcc13Stdenv,
+  stdenv,
   fetchFromCodeberg,
   autoreconfHook,
   fig2dev,
@@ -10,7 +10,7 @@
   SDL2,
 }:
 
-gcc13Stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "x11basic";
   version = "1.28-65";
 
@@ -57,6 +57,11 @@ gcc13Stdenv.mkDerivation (finalAttrs: {
     cp -r ../examples $out/share/.
   '';
 
+  # heavily assumes that unspecified arguments in prototypes allow arbitrary
+  # parameters, which is broken by c23. cannot be set via CFLAGS, as aspects of
+  # the install do not respect this.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = {
     homepage = "https://x11-basic.codeberg.page";
     description = "Basic interpreter and compiler with graphics capabilities";
