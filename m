From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixl: 1.5.0 -> 1.5.1
Date: Mon, 26 Oct 2026 17:30:47 +0000
Message-ID: <579308.patch.8d68a54f3412@nixpkgs.nixlore.dev>
In-Reply-To: <579308@nixpkgs.nixlore.dev>
References: <579308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579308/commits/8d68a54f3412a875432bc6862d9370bbb4635b68
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ai-dynamo/nixl/compare/v1.5.0...v1.5.1

Changelog: https://github.com/ai-dynamo/nixl/releases/tag/v1.5.1
---
 pkgs/by-name/ni/nixl/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
index 0a9652c48d14..4f5c5576a435 100644
--- a/pkgs/by-name/ni/nixl/package.nix
+++ b/pkgs/by-name/ni/nixl/package.nix
@@ -37,7 +37,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "nixl";
-  version = "1.5.0";
+  version = "1.5.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -46,7 +46,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ai-dynamo";
     repo = "nixl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZsYchzywmsxcZGv44v0tk3d5JJjYrpkYzL59D5jMME0=";
+    hash = "sha256-tk8OpbBac8UCZZV8dRNClXNOvemjtE3MuBwwZlo7Xek=";
   };
 
   postPatch =
@@ -59,6 +59,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
         --replace-fail 'm.ReaderLock()' 'm.lock_shared()' \
         --replace-fail 'm.ReaderUnlock()' 'm.unlock_shared()'
     ''
+    # asio 1.38 removed the deprecated io_context::post() member function
+    + ''
+      substituteInPlace src/plugins/ucx/ucx_backend.cpp \
+        --replace-fail \
+          'io_->post(' \
+          'asio::post(*io_, '
+    ''
     # Fix GDS plugin: Nix uses lib/ not lib64/
     + ''
       substituteInPlace src/plugins/cuda_gds/meson.build \
