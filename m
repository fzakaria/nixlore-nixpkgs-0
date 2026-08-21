From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-control-center: 2.1.2 -> 2.1.3
Date: Fri, 21 Aug 2026 15:23:55 +0000
Message-ID: <555096.patch.6fccefba3a8b@nixpkgs.nixlore.dev>
In-Reply-To: <555096@nixpkgs.nixlore.dev>
References: <555096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555096/commits/6fccefba3a8b1aa248ed7269b1d29cc94d83d5d6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-control-center/compare/v2.1.2...v2.1.3
---
 .../bu/budgie-control-center/package.nix      |  8 +++---
 .../bu/budgie-control-center/paths.patch      | 26 -------------------
 2 files changed, 4 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index d884edddb99c..afd7a1f47956 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -20,12 +20,12 @@
   gst_all_1,
   gnome-desktop,
   gnome-settings-daemon,
+  gnome-tecla,
   gsettings-desktop-schemas,
   gsound,
   gtk3,
   ibus,
   libepoxy,
-  libgnomekbd,
   libgtop,
   libgudev,
   libhandy,
@@ -68,14 +68,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-control-center";
-  version = "2.1.2";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-control-center";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-y/3qXIn8HI4S7K02ovZGT4ec/KJ93k/U82g4Rw3ZJQA=";
+    hash = "sha256-zxhMRmRfwBX8a7T0G4hq+zf3xVyryOiCYSOl4BbSObc=";
   };
 
   patches = [
@@ -83,7 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
       budgie_desktop = budgie-desktop;
       inherit
         cups
-        libgnomekbd
         shadow
         ;
       inherit networkmanagerapplet tzdata;
@@ -111,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     glib-networking
     gnome-desktop
+    gnome-tecla
     gst_all_1.gstreamer
     gnome-settings-daemon
     gsettings-desktop-schemas
diff --git a/pkgs/by-name/bu/budgie-control-center/paths.patch b/pkgs/by-name/bu/budgie-control-center/paths.patch
index 3d744e3ce2e9..c292ebbfad7f 100644
--- a/pkgs/by-name/bu/budgie-control-center/paths.patch
+++ b/pkgs/by-name/bu/budgie-control-center/paths.patch
@@ -37,32 +37,6 @@ index 25cda02d3..db664bc56 100644
                              &contents,
                              &length,
                              &error))
-diff --git a/panels/keyboard/cc-input-list-box.c b/panels/keyboard/cc-input-list-box.c
-index 191207490..37e0fddc2 100644
---- a/panels/keyboard/cc-input-list-box.c
-+++ b/panels/keyboard/cc-input-list-box.c
-@@ -62,7 +62,7 @@ struct _CcInputListBox {
- };
- 
- G_DEFINE_TYPE (CcInputListBox, cc_input_list_box, GTK_TYPE_LIST_BOX)
-- 
-+
- typedef struct
- {
-   CcInputListBox *panel;
-@@ -223,10 +223,10 @@ row_layout_cb (CcInputListBox *self,
-   layout_variant = cc_input_source_get_layout_variant (source);
- 
-   if (layout_variant && layout_variant[0])
--    commandline = g_strdup_printf ("gkbd-keyboard-display -l \"%s\t%s\"",
-+    commandline = g_strdup_printf ("@libgnomekbd@/bin/gkbd-keyboard-display -l \"%s\t%s\"",
- 				   layout, layout_variant);
-   else
--    commandline = g_strdup_printf ("gkbd-keyboard-display -l %s",
-+    commandline = g_strdup_printf ("@libgnomekbd@/bin/gkbd-keyboard-display -l %s",
- 				   layout);
- 
-   g_spawn_command_line_async (commandline, NULL);
 diff --git a/panels/network/connection-editor/net-connection-editor.c b/panels/network/connection-editor/net-connection-editor.c
 index 505b8ee25..62e94009f 100644
 --- a/panels/network/connection-editor/net-connection-editor.c
