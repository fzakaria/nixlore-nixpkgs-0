From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "gnugrep: disable gnulib tests to fix Darwin cross"
Date: Mon, 17 Nov 2025 02:21:41 +0000
Message-ID: <462444.patch.50592d73a24e@nixpkgs.nixlore.dev>
In-Reply-To: <462444@nixpkgs.nixlore.dev>
References: <462444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462444/commits/50592d73a24e100af0eb7303ebb3b6ecf45ca9ae
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f5ab93698da8b54218f1bd8f9e0cc930108bfb63.

It will re-enable the gnulib part of the test suite on aarch64-darwin,
since we now skip just the test case affected by thread safety changes
in locale interfaces.
---
 pkgs/tools/text/gnugrep/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index 55a716b0f66c..ba421ad98add 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -52,9 +52,8 @@ stdenv.mkDerivation {
   # Some gnulib tests fail
   # - on Musl: https://github.com/NixOS/nixpkgs/pull/228714
   # - on x86_64-darwin: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1576826330
-  # - when building on Darwin (cross-compilation): test-nl_langinfo-mt fails
   postPatch =
-    if stdenv.hostPlatform.isMusl || stdenv.buildPlatform.isDarwin then
+    if stdenv.hostPlatform.isMusl || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) then
       ''
         sed -i 's:gnulib-tests::g' Makefile.in
       ''
