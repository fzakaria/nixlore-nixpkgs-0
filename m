From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixl: 1.4.1 -> 1.5.0
Date: Wed, 30 Sep 2026 15:08:35 +0000
Message-ID: <568698.patch.d6d3857a9450@nixpkgs.nixlore.dev>
In-Reply-To: <568698@nixpkgs.nixlore.dev>
References: <568698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568698/commits/d6d3857a94508979eaf981e879259a60264e79cc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ai-dynamo/nixl/compare/v1.4.1...v1.5.0

Changelog: https://github.com/ai-dynamo/nixl/releases/tag/v1.5.0
---
 pkgs/by-name/ni/nixl/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
index c750082f56ab..6f9c40c5350c 100644
--- a/pkgs/by-name/ni/nixl/package.nix
+++ b/pkgs/by-name/ni/nixl/package.nix
@@ -36,7 +36,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "nixl";
-  version = "1.4.1";
+  version = "1.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -45,7 +45,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ai-dynamo";
     repo = "nixl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8cvvCOyKLB62VhjlXup9a9yqvMiXanax2DRBkjEUBVI=";
+    hash = "sha256-ZsYchzywmsxcZGv44v0tk3d5JJjYrpkYzL59D5jMME0=";
   };
 
   postPatch =
@@ -58,15 +58,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
         --replace-fail 'm.ReaderLock()' 'm.lock_shared()' \
         --replace-fail 'm.ReaderUnlock()' 'm.unlock_shared()'
     ''
-    # Fix asio::io_context::post() removed in asio 1.36+
-    # Use the free function asio::post(io_context, handler) instead
-    + ''
-      substituteInPlace src/plugins/ucx/ucx_backend.cpp \
-        --replace-fail 'io_->post(' 'asio::post(*io_, '
-    ''
     # Fix GDS plugin: Nix uses lib/ not lib64/
     + ''
-      substituteInPlace src/plugins/cuda_gds/meson.build src/plugins/gds_mt/meson.build \
+      substituteInPlace src/plugins/cuda_gds/meson.build \
         --replace-fail "'/lib64'" "'/lib'"
     '';
 
