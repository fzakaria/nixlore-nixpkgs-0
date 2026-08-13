From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23.libllvm: disable dsymutil codesign test
Date: Thu, 13 Aug 2026 10:58:09 +0000
Message-ID: <552246.patch.cda744e6097d@nixpkgs.nixlore.dev>
In-Reply-To: <552246@nixpkgs.nixlore.dev>
References: <552246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552246/commits/cda744e6097d2c75c6ebc5659d141cb995eaa327
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test depends on being able to sign a bundle, which sigtool is not
able to do. Once we have a compatible wrapper for rcodesign, which can
sign bundles, it should be possible to enable it again.
---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 74badbfbd169..c41d8c405b7d 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -341,6 +341,11 @@ stdenv.mkDerivation (
           lib.optionalString (stdenv.hostPlatform.isx86 && lib.versionOlder release_version "19") ''
             rm test/tools/dsymutil/ARM/obfuscated.test
           ''
+        +
+          # Requires a version of `codesign` that supports signing bundles, which sigtool does not support.
+          lib.optionalString (lib.versionAtLeast release_version "23") ''
+            rm test/tools/dsymutil/codesign.test
+          ''
       )
 
       +
