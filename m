From: "OG_OXY" <ogoxy.yt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Use mkDefault for default values in regreet.nix
Date: Mon, 03 Aug 2026 15:56:01 +0000
Message-ID: <548858.patch.5f5c9621aa69@nixpkgs.nixlore.dev>
In-Reply-To: <548858@nixpkgs.nixlore.dev>
References: <548858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548858/commits/5f5c9621aa695b8724cfb65d973c5a938f79ab5a
X-GitHub-Login: OG-OXY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was trying to build with the new services.displayManager.regreet = { option and realized every setting i set that happened to not be the default was causing build conflicts and then i realized it was coming from the nix store or nixpkgs repository.
---
 .../services/display-managers/regreet.nix        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
index 6ad452badbc6..2f980d225925 100644
--- a/nixos/modules/services/display-managers/regreet.nix
+++ b/nixos/modules/services/display-managers/regreet.nix
@@ -33,7 +33,7 @@ in
 
     settings = lib.mkOption {
       type = settingsFormat.type;
-      default = { };
+      default = lib.mkDefault { };
       description = ''
         ReGreet configuration file. Refer
         <https://github.com/rharish101/ReGreet/blob/main/regreet.sample.toml>
@@ -43,7 +43,7 @@ in
 
     cageArgs = lib.mkOption {
       type = lib.types.listOf lib.types.str;
-      default = [
+      default = lib.mkDefault [
         "-s"
         "-d"
       ];
@@ -58,7 +58,7 @@ in
 
     extraCss = lib.mkOption {
       type = lib.types.either lib.types.path lib.types.lines;
-      default = "";
+      default = lib.mkDefault "";
       description = ''
         Extra CSS rules to apply on top of the GTK theme. Refer to
         [GTK CSS Properties](https://docs.gtk.org/gtk4/css-properties.html) for
@@ -75,7 +75,7 @@ in
 
       name = lib.mkOption {
         type = lib.types.str;
-        default = "Adwaita";
+        default = lib.mkDefault "Adwaita";
         description = ''
           Name of the theme to use for regreet.
         '';
@@ -91,7 +91,7 @@ in
 
       name = lib.mkOption {
         type = lib.types.str;
-        default = "Adwaita";
+        default = lib.mkDefault "Adwaita";
         description = ''
           Name of the icon theme to use for regreet.
         '';
@@ -107,7 +107,7 @@ in
 
       name = lib.mkOption {
         type = lib.types.str;
-        default = "Cantarell";
+        default = lib.mkDefault "Cantarell";
         description = ''
           Name of the font to use for regreet.
         '';
@@ -115,7 +115,7 @@ in
 
       size = lib.mkOption {
         type = lib.types.ints.positive;
-        default = 16;
+        default = lib.mkDefault 16;
         description = ''
           Size of the font to use for regreet.
         '';
@@ -131,7 +131,7 @@ in
 
       name = lib.mkOption {
         type = lib.types.str;
-        default = "Adwaita";
+        default = lib.mkDefault "Adwaita";
         description = ''
           Name of the cursor theme to use for regreet.
         '';
