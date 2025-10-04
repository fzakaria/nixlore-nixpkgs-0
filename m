From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tbb_2022: fix build for RiscV
Date: Sat, 04 Oct 2025 10:26:07 +0000
Message-ID: <448502.patch.0a15e308790d@nixpkgs.nixlore.dev>
In-Reply-To: <448502@nixpkgs.nixlore.dev>
References: <448502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448502/commits/0a15e308790d260aba7e29ca59f78bb9ca2b4571
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tbb_2022/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tb/tbb_2022/package.nix b/pkgs/by-name/tb/tbb_2022/package.nix
index 807ca45e9038..c9c3e00b6298 100644
--- a/pkgs/by-name/tb/tbb_2022/package.nix
+++ b/pkgs/by-name/tb/tbb_2022/package.nix
@@ -67,9 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=stringop-overflow";
 
     # Fix undefined reference errors with version script under LLVM.
-    NIX_LDFLAGS = lib.optionalString (
-      stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
-    ) "--undefined-version";
+    NIX_LDFLAGS =
+      lib.optionalString (
+        stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
+      ) "--undefined-version"
+      + lib.optionalString stdenv.hostPlatform.isRiscV "-latomic";
   };
 
   meta = {
