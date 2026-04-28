From: "connordennyomalley" <connordennyomalley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ginac: build using gcc
Date: Tue, 28 Apr 2026 11:37:46 +0000
Message-ID: <514390.patch.d33e2870fd37@nixpkgs.nixlore.dev>
In-Reply-To: <514390@nixpkgs.nixlore.dev>
References: <514390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514390/commits/d33e2870fd37a5719a334e7e21bec9d6c2511f1f
X-GitHub-Login: connordennyomalley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin the stdenv uses clang, which builds binaries that crash with
example inputs, "SIGSEGV (Address boundary error)". Ginac documentation
says "We used GCC for development so if you have a different compiler
you are on your own." Switching to always using gcc aligns the
derivation with the build instructions.
---
 pkgs/by-name/gi/ginac/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/ginac/package.nix b/pkgs/by-name/gi/ginac/package.nix
index 87406bb062c0..046ff433ed28 100644
--- a/pkgs/by-name/gi/ginac/package.nix
+++ b/pkgs/by-name/gi/ginac/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  gccStdenv,
   fetchurl,
   cln,
   pkg-config,
@@ -9,7 +10,7 @@
   python3,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+gccStdenv.mkDerivation (finalAttrs: {
   pname = "ginac";
   version = "1.8.10";
 
