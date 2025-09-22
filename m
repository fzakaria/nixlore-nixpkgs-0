From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] moltenvk: allow unchecked API usage
Date: Mon, 22 Sep 2025 02:20:58 +0000
Message-ID: <445119.patch.aef75df9ee70@nixpkgs.nixlore.dev>
In-Reply-To: <445119@nixpkgs.nixlore.dev>
References: <445119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445119/commits/aef75df9ee709eb1db2ca118d037dc8dbba53db3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MoltenVK does its own checks at runtime and varies API usage based on
the MSL version, which obviates the need for availability checks.
---
 pkgs/by-name/mo/moltenvk/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
index 69e7480aff5a..d136a116e19c 100644
--- a/pkgs/by-name/mo/moltenvk/package.nix
+++ b/pkgs/by-name/mo/moltenvk/package.nix
@@ -98,7 +98,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   env.NIX_CFLAGS_COMPILE = toString (
-    lib.optional (stdenv.cc.libcxx != null) "-isystem ${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
+    # MoltenVK does its own checks for availability by probing the version at runtime and checking the MSL version.
+    [ "-Wno-error=unguarded-availability" ]
+    ++ lib.optional (
+      stdenv.cc.libcxx != null
+    ) "-isystem ${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
     ++ [
       "-I${lib.getDev spirv-cross}/include/spirv_cross"
       "-I${lib.getDev spirv-headers}/include/spirv/unified1"
