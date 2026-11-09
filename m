From: "ScrambeldBacon" <154401695+KY0000l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix build
Date: Mon, 09 Nov 2026 20:32:48 +0000
Message-ID: <585679.patch.9bfbda42756a@nixpkgs.nixlore.dev>
In-Reply-To: <585679@nixpkgs.nixlore.dev>
References: <585679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585679/commits/9bfbda42756a9cb8ec62c2475e9367cb5dfb7d8f
X-GitHub-Login: KY0000l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many rust packages are now broken because of the recent change to system libraries in rust builds. See PR#537108
---
 pkgs/by-name/uk/ukmm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
index 16a6417e556d..c9286f149b24 100644
--- a/pkgs/by-name/uk/ukmm/package.nix
+++ b/pkgs/by-name/uk/ukmm/package.nix
@@ -12,6 +12,7 @@
   makeDesktopItem,
   copyDesktopItems,
   nix-update-script,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -38,8 +39,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libglvnd
     libxkbcommon
     openssl
+    zstd
   ];
 
+  # zarchive's zstd-sys dependency links against libzstd statically, but
+  # nixpkgs' zstd is shared-only by default, so use a static-enabled build
+  # and tell rustc where to find libzstd.a
+  env.RUSTFLAGS = "-L native=${lib.getLib (zstd.override { enableStatic = true; })}/lib";
+
   # Force linking to libEGL, which is always dlopen()ed, and to
   # libwayland-client & libxkbcommon, which is dlopen()ed based on the
   # winit backend.
