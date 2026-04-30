From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autokey: cleanup
Date: Thu, 30 Apr 2026 03:29:13 +0000
Message-ID: <514936.patch.d8af99866745@nixpkgs.nixlore.dev>
In-Reply-To: <514936@nixpkgs.nixlore.dev>
References: <514936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514936/commits/d8af9986674564c260eb88e9b2345812ccc42f43
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autokey/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
index 1fd01249abf9..6f8fea107ee3 100644
--- a/pkgs/by-name/au/autokey/package.nix
+++ b/pkgs/by-name/au/autokey/package.nix
@@ -4,9 +4,12 @@
   fetchFromGitHub,
   wrapGAppsHook3,
   gobject-introspection,
+  imagemagick,
   gtksourceview3,
   libappindicator-gtk3,
   libnotify,
+  xautomation,
+  xwd,
   zenity,
   wmctrl,
 }:
@@ -19,7 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "autokey";
     repo = "autokey";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-d1WJLqkdC7QgzuYdnxYhajD3DtCpgceWCAxGrk0KKew=";
   };
 
@@ -51,7 +54,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   runtimeDeps = [
+    imagemagick
     zenity
+    xautomation
+    xwd
     wmctrl
   ];
 
@@ -67,9 +73,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://github.com/autokey/autokey";
     description = "Desktop automation utility for Linux and X11";
-    license = with lib.licenses; [ gpl3 ];
+    homepage = "https://github.com/autokey/autokey";
+    changelog = "https://github.com/autokey/autokey/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ gpl3Plus ];
     maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.linux;
   };
