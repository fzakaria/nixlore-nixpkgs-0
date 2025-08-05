From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherlock-launcher: fix stack overflow on launch
Date: Tue, 05 Aug 2025 21:33:52 +0000
Message-ID: <431274.patch.d87223be4b4c@nixpkgs.nixlore.dev>
In-Reply-To: <431274@nixpkgs.nixlore.dev>
References: <431274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431274/commits/d87223be4b4cd28feda38966f823e3ab5d34918f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `wrapGAppsHook`, like upstream uses, to resolve issue that causes a
stack overflow on trying to launch the application.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/sh/sherlock-launcher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/sherlock-launcher/package.nix b/pkgs/by-name/sh/sherlock-launcher/package.nix
index f16eda87dca0..96f481984d75 100644
--- a/pkgs/by-name/sh/sherlock-launcher/package.nix
+++ b/pkgs/by-name/sh/sherlock-launcher/package.nix
@@ -13,6 +13,7 @@
   gdk-pixbuf,
   librsvg,
   nix-update-script,
+  wrapGAppsHook4,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     glib
+    wrapGAppsHook4
   ];
 
   buildInputs = [
