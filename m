From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kvmtool: add riscv64-linux support
Date: Sun, 11 Oct 2026 12:57:38 +0000
Message-ID: <572802.patch.136eba16abc6@nixpkgs.nixlore.dev>
In-Reply-To: <572802@nixpkgs.nixlore.dev>
References: <572802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572802/commits/136eba16abc6b4044b18741dec59fedb58bc3974
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvmtool/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kv/kvmtool/package.nix b/pkgs/by-name/kv/kvmtool/package.nix
index ea22703abe0a..147ea7b6425c 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -5,6 +5,10 @@
   dtc,
 }:
 
+let
+  withLibfdt = stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64;
+in
+
 stdenv.mkDerivation {
   pname = "kvmtool";
   version = "0-unstable-2026-08-06";
@@ -17,7 +21,7 @@ stdenv.mkDerivation {
 
   patches = [ ./strlcpy-glibc-2.38-fix.patch ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isAarch64 [ dtc ];
+  buildInputs = lib.optionals withLibfdt [ dtc ];
 
   # glibc 2.43 C23 const-preserving strchr/strstr macros
   env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
@@ -29,7 +33,7 @@ stdenv.mkDerivation {
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
     "ARCH=${stdenv.hostPlatform.linuxArch}"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+  ++ lib.optionals withLibfdt [
     "LIBFDT_DIR=${dtc}/lib"
   ];
 
@@ -45,6 +49,7 @@ stdenv.mkDerivation {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
     ];
     mainProgram = "lkvm";
   };
