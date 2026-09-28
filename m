From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] zathuraPkgs.zathura_wrapper: cleanup and modernize
Date: Mon, 28 Sep 2026 22:58:40 +0000
Message-ID: <568046.patch.c27a6132dbb1@nixpkgs.nixlore.dev>
In-Reply-To: <568046@nixpkgs.nixlore.dev>
References: <568046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568046/commits/c27a6132dbb15fb2b7d3a5507083840b6c2435b3
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- inherit meta from zathura_core
- add strictDeps and __structuredAttrs
---
 .../misc/zathura/core/default.nix             |  6 +++++
 pkgs/applications/misc/zathura/wrapper.nix    | 22 +++++++++----------
 2 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index d2e552ea3751..0fd25f1a9346 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -120,6 +120,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://pwmt.org/projects/zathura";
     description = "Core component for zathura PDF viewer";
+    longDescription = ''
+      Zathura is a highly customizable and functional PDF viewer based on the
+      poppler rendering library and the GTK toolkit. The idea behind zathura
+      is an application that provides a minimalistic and space saving interface
+      as well as an easy usage that mainly focuses on keyboard interaction.
+    '';
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mithicspirit ];
diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
index 46c602e15563..e44dc375e8a4 100644
--- a/pkgs/applications/misc/zathura/wrapper.nix
+++ b/pkgs/applications/misc/zathura/wrapper.nix
@@ -22,6 +22,9 @@ symlinkJoin {
   inherit (zathura_core) version;
   pname = "zathura-with-plugins";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   paths =
     with zathura_core;
     [
@@ -56,20 +59,17 @@ symlinkJoin {
     '';
 
   meta = {
-    homepage = "https://pwmt.org/projects/zathura";
-    description = "Highly customizable and functional PDF viewer";
-    longDescription = ''
-      Zathura is a highly customizable and functional PDF viewer based on the
-      poppler rendering library and the GTK toolkit. The idea behind zathura
-      is an application that provides a minimalistic and space saving interface
-      as well as an easy usage that mainly focuses on keyboard interaction.
-    '';
-    license = lib.licenses.zlib;
-    platforms = lib.platforms.unix;
+    inherit (zathura_core.meta)
+      homepage
+      description
+      longDescription
+      license
+      platforms
+      mainProgram
+      ;
     maintainers = with lib.maintainers; [
       TethysSvensson
       mithicspirit
     ];
-    mainProgram = "zathura";
   };
 }
