From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shadps4: 0.20.0 -> 0.21.0
Date: Sun, 01 Nov 2026 22:25:28 +0000
Message-ID: <581978.patch.8f3fada893fe@nixpkgs.nixlore.dev>
In-Reply-To: <581978@nixpkgs.nixlore.dev>
References: <581978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581978/commits/8f3fada893fe8537ef08abf82139b89aa73ec8a4
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.21.0
Diff: https://github.com/shadps4-emu/shadPS4/compare/v.0.20.0...v.0.21.0

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/sh/shadps4/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 28756f86de11..c052fc80ff18 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -53,7 +53,6 @@
   vulkan-memory-allocator,
   xbyak,
   xxhash,
-  zarchive,
   zstd,
   zlib,
   nix-update-script,
@@ -63,13 +62,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-xf8m8mVP1YyfocLLsH4YhBzVpkOQQQTtq2SDkyuI5EU=";
+    hash = "sha256-RY6MJdyY/fAESDp8HusNYLVgZrZNbt1j76I22CZIyoE=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
@@ -91,7 +90,8 @@ clangStdenv.mkDerivation (finalAttrs: {
         spdlog \
         libressl \
         ImGuiFileDialog \
-        protobuf
+        protobuf \
+        zarchive
     '';
   };
 
@@ -172,7 +172,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     vulkan-memory-allocator
     xbyak
     xxhash
-    zarchive
     zstd
     zlib
   ];
