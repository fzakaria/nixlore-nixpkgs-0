From: "parth" <parth@mehrotra.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook-desktop: fix missing libxkbcommon at runtime; build lockbook-desktop crate
Date: Thu, 09 Jul 2026 11:23:30 +0000
Message-ID: <539954.patch.d7453cb8eb3d@nixpkgs.nixlore.dev>
In-Reply-To: <539954@nixpkgs.nixlore.dev>
References: <539954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539954/commits/d7453cb8eb3dc03e27b88b203ab9f99dd5324dff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5f860d8f288ebbc94d1eb8990a6d30cd10b80e8)
---
 pkgs/by-name/lo/lockbook-desktop/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
index 7a553d786a10..202438779974 100644
--- a/pkgs/by-name/lo/lockbook-desktop/package.nix
+++ b/pkgs/by-name/lo/lockbook-desktop/package.nix
@@ -40,17 +40,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     gobject-introspection
     gdk-pixbuf
-    libxkbcommon
   ];
 
   runtimeDependencies = [
     vulkan-loader
+    libxkbcommon
   ];
 
   doCheck = false; # there are no cli tests
   cargoBuildFlags = [
     "--package"
-    "lockbook-linux"
+    "lockbook-desktop"
   ];
 
   desktopItems = makeDesktopItem {
@@ -67,7 +67,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postInstall = ''
-    mv $out/bin/lockbook-linux $out/bin/lockbook-desktop
     install -D docs/graphics/logo.svg $out/share/icons/hicolor/scalable/apps/lockbook.svg
   '';
 
