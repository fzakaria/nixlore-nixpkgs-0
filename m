From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2010: 0-unstable-2026-09-02 -> 0-unstable-2026-11-22
Date: Thu, 26 Nov 2026 00:01:25 +0000
Message-ID: <593349.patch.5b50600ac733@nixpkgs.nixlore.dev>
In-Reply-To: <593349@nixpkgs.nixlore.dev>
References: <593349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593349/commits/5b50600ac7334089cc33653a4c765de03925ae22
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../cores/mame2010-path-default-slash.patch   | 100 ++++++++++++++++++
 .../li/libretroPackages/cores/mame2010.nix    |  13 ++-
 2 files changed, 110 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/mame2010-path-default-slash.patch

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2010-path-default-slash.patch b/pkgs/by-name/li/libretroPackages/cores/mame2010-path-default-slash.patch
new file mode 100644
index 000000000000..45ac75f98cf1
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2010-path-default-slash.patch
@@ -0,0 +1,100 @@
+From 306b961db16c52892883265058015c1e6253ed8a Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Wed, 25 Nov 2026 20:17:15 -0300
+Subject: [PATCH] osd/retro: use PATH_DEFAULT_SLASH from libretro-common
+
+The libretro-common update in 6596f3248b renamed path_default_slash()
+to PATH_DEFAULT_SLASH(), and retromain.c still used the old name, so
+the build failed.
+---
+ src/osd/retro/retromain.c | 36 ++++++++++++++++++------------------
+ 1 file changed, 18 insertions(+), 18 deletions(-)
+
+diff --git a/src/osd/retro/retromain.c b/src/osd/retro/retromain.c
+index 0831671..2efdb44 100755
+--- a/src/osd/retro/retromain.c
++++ b/src/osd/retro/retromain.c
+@@ -280,13 +280,13 @@ void retro_init (void)
+    if (environ_cb(RETRO_ENVIRONMENT_GET_SYSTEM_DIRECTORY, &system_dir) && system_dir)
+    {
+        // use a subfolder in the system directory with the core name (ie mame2010)
+-        snprintf(libretro_system_directory, sizeof(libretro_system_directory), "%s%s%s", system_dir, path_default_slash(), core_name);
++        snprintf(libretro_system_directory, sizeof(libretro_system_directory), "%s%s%s", system_dir, PATH_DEFAULT_SLASH(), core_name);
+    }
+ 
+    if (environ_cb(RETRO_ENVIRONMENT_GET_SAVE_DIRECTORY, &save_dir) && save_dir)
+    {
+        // use a subfolder in the save directory with the core name (ie mame2010)
+-        snprintf(libretro_save_directory, sizeof(libretro_save_directory), "%s%s%s", save_dir, path_default_slash(), core_name);
++        snprintf(libretro_save_directory, sizeof(libretro_save_directory), "%s%s%s", save_dir, PATH_DEFAULT_SLASH(), core_name);
+    }
+    else
+    {
+@@ -297,40 +297,40 @@ void retro_init (void)
+     path_mkdir(libretro_save_directory);
+  
+     // content loaded from mame2010 subfolder within the libretro system folder
+-    snprintf(samplepath, sizeof(samplepath), "%s%s%s", libretro_system_directory, path_default_slash(), "samples");
++    snprintf(samplepath, sizeof(samplepath), "%s%s%s", libretro_system_directory, PATH_DEFAULT_SLASH(), "samples");
+     path_mkdir(samplepath);
+-    snprintf(artpath, sizeof(artpath), "%s%s%s", libretro_system_directory, path_default_slash(), "artwork");
++    snprintf(artpath, sizeof(artpath), "%s%s%s", libretro_system_directory, PATH_DEFAULT_SLASH(), "artwork");
+     path_mkdir(artpath);
+-    snprintf(fontpath, sizeof(fontpath), "%s%s%s", libretro_system_directory, path_default_slash(), "fonts");
++    snprintf(fontpath, sizeof(fontpath), "%s%s%s", libretro_system_directory, PATH_DEFAULT_SLASH(), "fonts");
+     path_mkdir(fontpath);
+-    snprintf(crosshairpath, sizeof(crosshairpath), "%s%s%s", libretro_system_directory, path_default_slash(), "crosshairs");
++    snprintf(crosshairpath, sizeof(crosshairpath), "%s%s%s", libretro_system_directory, PATH_DEFAULT_SLASH(), "crosshairs");
+     path_mkdir(crosshairpath);
+ 
+     // user-generated content loaded from mame2010 subfolder within the libretro save folder
+-    snprintf(ctrlrpath, sizeof(ctrlrpath), "%s%s%s", libretro_save_directory, path_default_slash(), "ctrlr");
++    snprintf(ctrlrpath, sizeof(ctrlrpath), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "ctrlr");
+     path_mkdir(ctrlrpath);
+-    snprintf(inipath, sizeof(inipath), "%s%s%s", libretro_save_directory, path_default_slash(), "ini");
++    snprintf(inipath, sizeof(inipath), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "ini");
+     path_mkdir(inipath);
+-    snprintf(cfg_directory, sizeof(cfg_directory), "%s%s%s", libretro_save_directory, path_default_slash(), "cfg");
++    snprintf(cfg_directory, sizeof(cfg_directory), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "cfg");
+     path_mkdir(cfg_directory);
+-    snprintf(nvram_directory, sizeof(nvram_directory), "%s%s%s", libretro_save_directory, path_default_slash(), "nvram");
++    snprintf(nvram_directory, sizeof(nvram_directory), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "nvram");
+     path_mkdir(nvram_directory);
+-    snprintf(memcard_directory, sizeof(memcard_directory), "%s%s%s", libretro_save_directory, path_default_slash(), "memcard");
++    snprintf(memcard_directory, sizeof(memcard_directory), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "memcard");
+     path_mkdir(memcard_directory);
+-    snprintf(input_directory, sizeof(input_directory), "%s%s%s", libretro_save_directory, path_default_slash(), "input");
++    snprintf(input_directory, sizeof(input_directory), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "input");
+     path_mkdir(input_directory);
+-    snprintf(image_directory, sizeof(image_directory), "%s%s%s", libretro_save_directory, path_default_slash(), "image");
++    snprintf(image_directory, sizeof(image_directory), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "image");
+     path_mkdir(image_directory);
+-    snprintf(diff_directory, sizeof(diff_directory), "%s%s%s", libretro_save_directory, path_default_slash(), "diff");
++    snprintf(diff_directory, sizeof(diff_directory), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "diff");
+     path_mkdir(diff_directory);
+-    snprintf(hiscore_directory, sizeof(hiscore_directory), "%s%s%s", libretro_save_directory, path_default_slash(), "hi");
++    snprintf(hiscore_directory, sizeof(hiscore_directory), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "hi");
+     path_mkdir(hiscore_directory);    
+-    snprintf(comment_directory, sizeof(comment_directory), "%s%s%s", libretro_save_directory, path_default_slash(), "comment");
++    snprintf(comment_directory, sizeof(comment_directory), "%s%s%s", libretro_save_directory, PATH_DEFAULT_SLASH(), "comment");
+     path_mkdir(comment_directory);
+ 
+     char mameini_path[1024];
+     
+-    snprintf(mameini_path, sizeof(mameini_path), "%s%s%s", inipath, path_default_slash(), "mame.ini");
++    snprintf(mameini_path, sizeof(mameini_path), "%s%s%s", inipath, PATH_DEFAULT_SLASH(), "mame.ini");
+     if(!path_is_valid(mameini_path))
+     {
+         retro_log(RETRO_LOG_INFO, "[MAME 2010] mame.ini not found at: %s\n", mameini_path);
+@@ -362,7 +362,7 @@ static int parse_path(char* path, char* gamePath, char* gameName)
+ 		return 0;
+ 
+ 	for (i = len - 1; i >=0; i--) {
+-		if (path[i] == path_default_slash()[0]) {
++		if (path[i] == PATH_DEFAULT_SLASH()[0]) {
+ 			slashIndex = i;
+ 			break;
+ 		} else
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2010.nix b/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
index 0eef0eab8aae..0c27e7aa1209 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
@@ -6,15 +6,22 @@
 }:
 mkLibretroCore {
   core = "mame2010";
-  version = "0-unstable-2026-09-02";
+  version = "0-unstable-2026-11-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2010-libretro";
-    rev = "dff8aadd1c3f38215af3955746d6e19abe0ddcea";
-    hash = "sha256-UfppTEDAnUkV8RzAlbsZIRjYy6Jj2GMWOp3T3lsix68=";
+    rev = "16a9093cf0fded4895c035e7fb01e88f38eaf08d";
+    hash = "sha256-HDTTdvKx1nYDQ93UUcnebTfX8VB1xWDKBpcQ4KTt4fA=";
   };
 
+  patches = [
+    # Fix the build: the libretro-common update renamed path_default_slash()
+    # to PATH_DEFAULT_SLASH(), but retromain.c still used the old name
+    # https://github.com/libretro/mame2010-libretro/pull/176
+    ./mame2010-path-default-slash.patch
+  ];
+
   makefile = "Makefile";
   makeFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
     "PTR64=1"
