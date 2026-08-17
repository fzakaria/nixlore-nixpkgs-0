From: "Artur Kowalski" <arturkow2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkmark: build with wayland support
Date: Mon, 17 Aug 2026 12:49:11 +0000
Message-ID: <553646.patch.c3efa9c3f365@nixpkgs.nixlore.dev>
In-Reply-To: <553646@nixpkgs.nixlore.dev>
References: <553646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553646/commits/c3efa9c3f365ea1f2862742c19558bfe76bebd9e
X-GitHub-Login: arturkow2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are missing wayland-scanner dependency, as we don't explicitly
specify what features should be enabled and what not, meson fails back
to autodetecting.
---
 pkgs/by-name/vk/vkmark/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vk/vkmark/package.nix b/pkgs/by-name/vk/vkmark/package.nix
index 856a5f66f375..62b64130801c 100644
--- a/pkgs/by-name/vk/vkmark/package.nix
+++ b/pkgs/by-name/vk/vkmark/package.nix
@@ -8,6 +8,7 @@
   vulkan-headers,
   vulkan-loader,
   libgbm,
+  wayland-scanner,
   wayland-protocols,
   wayland,
   glm,
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    wayland-scanner
   ];
   buildInputs = [
     vulkan-headers
