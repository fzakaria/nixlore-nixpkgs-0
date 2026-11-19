From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmlint: fix build on aarch64-linux
Date: Thu, 19 Nov 2026 23:27:44 +0000
Message-ID: <590660.patch.991dba4f3951@nixpkgs.nixlore.dev>
In-Reply-To: <590660@nixpkgs.nixlore.dev>
References: <590660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590660/commits/991dba4f395188f9baeac4d6cf4211497078c216
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmlint/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
index 2573e7a7bc86..b69391346a0d 100644
--- a/pkgs/by-name/rm/rmlint/package.nix
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -67,6 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
     elfutils
   ];
 
+  # gcc false positive in the vendored blake3 on aarch64, upstream builds with -Werror
+  env = lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isAarch64) {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=stringop-overflow"
+      "-Wno-error=array-bounds"
+    ];
+  };
+
   # Otherwise the install would use upstream's default prefix /usr/local.
   prefixKey = "PREFIX=";
 
