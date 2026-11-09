From: =?utf-8?q?C=C3=A9dric_Prezelin?= <cedric.prezelin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-loader: fix layer negotiation failure
Date: Mon, 09 Nov 2026 09:53:24 +0000
Message-ID: <585354.patch.cecafec2a3d3@nixpkgs.nixlore.dev>
In-Reply-To: <585354@nixpkgs.nixlore.dev>
References: <585354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585354/commits/cecafec2a3d32e40f320fad29c9c8111b4bc2208
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport KhronosGroup/Vulkan-Loader#2026 to skip layers that reject
interface negotiation, including during device creation and enumeration.
This fixes spurious vkGetInstanceProcAddr errors with inactive lsfg-vk
profiles.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/vu/vulkan-loader/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index a6dff86e3b90..25fa54b65b46 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   libx11,
@@ -26,7 +27,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hm+e1rynOMa9uBGSzmxaYgzR32ZhWV9VC2q961UoCKo=";
   };
 
-  patches = [ ./fix-pkgconfig.patch ];
+  patches = [
+    ./fix-pkgconfig.patch
+    # Remove when included in a Vulkan SDK release.
+    # https://github.com/KhronosGroup/Vulkan-Loader/pull/2026
+    (fetchpatch {
+      name = "vulkan-loader-layer-negotiation.patch";
+      url = "https://github.com/KhronosGroup/Vulkan-Loader/compare/b8b96a2862bff1eed468e602d43f706beae89cf1...463abc54b4f43c1fa9cf505c4094565f51fc0391.diff";
+      hash = "sha256-LUQqX3Mb1nfh8JofZ0NVAv6Id3qvRtDznS1/lgHBa+E=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
