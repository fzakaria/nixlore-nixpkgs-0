From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffutils: add passthru.binlore for diff
Date: Wed, 02 Dec 2026 17:51:05 +0000
Message-ID: <596727.patch.0bd920d46f86@nixpkgs.nixlore.dev>
In-Reply-To: <596727@nixpkgs.nixlore.dev>
References: <596727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596727/commits/0bd920d46f865d29b92b2331a2f5011d4315cd58
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider this Nix expression:

  let
    pkgs = import /path/to/nixpkgs { };
  in

  pkgs.resholve.writeScript "diff-binlore-test"
    {
      interpreter = pkgs.lib.meta.getExe pkgs.bash;
      inputs = [ pkgs.diffutils ];
    }
    ''
      diff --help
    ''

Before this change, that expression would fail to build because resholve
would think that diff might be able to execute its arguments. This
change fixes that problem.
---
 pkgs/by-name/di/diffutils/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/di/diffutils/package.nix b/pkgs/by-name/di/diffutils/package.nix
index fdb8f67ea61f..45cd6ff2be41 100644
--- a/pkgs/by-name/di/diffutils/package.nix
+++ b/pkgs/by-name/di/diffutils/package.nix
@@ -5,6 +5,7 @@
   updateAutotoolsGnuConfigScriptsHook,
   xz,
   coreutils ? null,
+  binlore,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -86,6 +87,15 @@ stdenv.mkDerivation (finalAttrs: {
   # Test failure on QEMU only (#300550)
   doCheck = !stdenv.buildPlatform.isRiscV64;
 
+  # I took a look at this page [1] from the manual for GNU Diffutils (version
+  # 3.12), and it doesn’t say anything about diff being able to execute its
+  # arguments.
+  #
+  # [1]: <https://www.gnu.org/software/diffutils/manual/html_node/diff-Options.html>
+  passthru.binlore.out = binlore.synthesize finalAttrs.finalPackage ''
+    execer cannot bin/diff
+  '';
+
   meta = {
     homepage = "https://www.gnu.org/software/diffutils/diffutils.html";
     description = "Commands for showing the differences between files (diff, cmp, etc.)";
