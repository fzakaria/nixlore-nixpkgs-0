From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcddb: suppress incompatible pointer type error with Clang 23
Date: Wed, 09 Dec 2026 19:29:06 +0000
Message-ID: <599989.patch.2fe838b15cca@nixpkgs.nixlore.dev>
In-Reply-To: <599989@nixpkgs.nixlore.dev>
References: <599989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599989/commits/2fe838b15cca46f317b0badc719aa673b674b094
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already done for GCC 14, so make it unconditional.
---
 pkgs/by-name/li/libcddb/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libcddb/package.nix b/pkgs/by-name/li/libcddb/package.nix
index 0a79e0daae11..b42209f55c5b 100644
--- a/pkgs/by-name/li/libcddb/package.nix
+++ b/pkgs/by-name/li/libcddb/package.nix
@@ -21,9 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     "ac_cv_func_realloc_0_nonnull=yes"
   ];
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  };
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
 
   doCheck = false; # fails 3 of 5 tests with locale errors
 
