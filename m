From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] c-blosc: add snappySupport option
Date: Tue, 09 Jun 2026 00:30:52 +0000
Message-ID: <529715.patch.b6ef0002fdbe@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/b6ef0002fdbefd7e5a5c3f89a6a0e73863047dba
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opt-in (default off) external Snappy codec. Upstream deactivates it by
default and ships no bundled copy; the flag is only added when enabled,
so existing consumers are unaffected.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/by-name/c-/c-blosc/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc/package.nix b/pkgs/by-name/c-/c-blosc/package.nix
index a84969e2a80b..1daa4d57f425 100644
--- a/pkgs/by-name/c-/c-blosc/package.nix
+++ b/pkgs/by-name/c-/c-blosc/package.nix
@@ -7,8 +7,10 @@
   testers,
 
   static ? stdenv.hostPlatform.isStatic,
+  snappySupport ? false,
 
   lz4,
+  snappy,
   zlib,
   zstd,
 }:
@@ -51,7 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
     zlib
     zstd
-  ];
+  ]
+  ++ lib.optional snappySupport snappy;
 
   cmakeFlags = [
     "-DBUILD_STATIC=${if static then "ON" else "OFF"}"
@@ -64,7 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_EXAMPLES=OFF"
     "-DBUILD_BENCHMARKS=OFF"
     "-DBUILD_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
-  ];
+  ]
+  ++ lib.optional snappySupport "-DDEACTIVATE_SNAPPY=OFF";
 
   doCheck = !static;
 
