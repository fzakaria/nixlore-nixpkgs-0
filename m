From: "Chen Pan" <pan0xc@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-extension-manager: 0.6.5 -> 0.7.0
Date: Sat, 07 Nov 2026 06:20:11 +0000
Message-ID: <584304.patch.80ed890efd54@nixpkgs.nixlore.dev>
In-Reply-To: <584304@nixpkgs.nixlore.dev>
References: <584304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584304/commits/80ed890efd546c9cbfdc305a61b84246e75e68bf
X-GitHub-Login: pan0xc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mjakeman/extension-manager/releases/tag/v0.7.0

To ensure a successful build, I consulted https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fr/fractal/package.nix and added the missing dependencies.
---
 pkgs/by-name/gn/gnome-extension-manager/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-extension-manager/package.nix b/pkgs/by-name/gn/gnome-extension-manager/package.nix
index 610295908e8a..4f8e24fb5f7d 100644
--- a/pkgs/by-name/gn/gnome-extension-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-extension-manager/package.nix
@@ -15,23 +15,25 @@
   wrapGAppsHook4,
 
   blueprint-compiler,
+  glycin-loaders,
   gtk4,
   json-glib,
   libadwaita,
   libbacktrace,
+  libglycin-gtk4,
   libsoup_3,
   libxml2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-extension-manager";
-  version = "0.6.5";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "mjakeman";
     repo = "extension-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AlhY+jrHU09IhivJlU4A5v9w8NX//Z9ZIBjfz7gsvrM=";
+    hash = "sha256-af0Ml6JULE0+jBSeB7CSrv+8/1XasSv+fbUYqDoe4/4=";
   };
 
   nativeBuildInputs = [
@@ -49,10 +51,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     blueprint-compiler
+    glycin-loaders
     gtk4
     json-glib
     libadwaita
     libbacktrace
+    libglycin-gtk4
     libsoup_3
     libxml2
   ];
