From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alcom: set WEBKIT_DISABLE_COMPOSITING_MODE
Date: Wed, 27 Aug 2025 07:44:15 +0000
Message-ID: <437431.patch.ddd0854fa108@nixpkgs.nixlore.dev>
In-Reply-To: <437431@nixpkgs.nixlore.dev>
References: <437431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437431/commits/ddd0854fa108514a656a5e01352785ecb87097e4
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/435243

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/al/alcom/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index fb58e6d60d59..e1c355c675f5 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -65,6 +65,13 @@ rustPlatform.buildRustPackage {
   };
   npmRoot = subdir;
 
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(
+      # See https://github.com/NixOS/nixpkgs/issues/435243
+      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+    )
+  '';
+
   meta = {
     description = "Experimental GUI application to manage VRChat Unity Projects";
     homepage = "https://github.com/vrc-get/vrc-get";
