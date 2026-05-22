From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtapi: fix build with gcc 15
Date: Fri, 22 May 2026 13:02:39 +0000
Message-ID: <523024.patch.585063e202ea@nixpkgs.nixlore.dev>
In-Reply-To: <523024@nixpkgs.nixlore.dev>
References: <523024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523024/commits/585063e202eac73267bc415d5f74a5b05e7c3cf9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtapi/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
index 7cc4d917ad7f..81de7f9854c4 100644
--- a/pkgs/by-name/li/libtapi/package.nix
+++ b/pkgs/by-name/li/libtapi/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   ninja,
   python3,
@@ -57,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-Check-for-no_exported_symbols-linker-support.patch
     # Fix build on Linux. GCC is more picky than clang about the field order.
     ./0003-Match-designator-order-with-declaration-order.patch
+    # Add missing <cstdint> include for gcc 15.
+    (fetchpatch2 {
+      url = "https://github.com/llvm/llvm-project/commit/e2f25af711425fb238317582441f4bda56131891.patch?full_index=1";
+      hash = "sha256-zJwl4aeX71UR7a8XHpKl4atbw+hEGCHOQmiFLIJirTY=";
+    })
   ];
 
   postPatch = ''
