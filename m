From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] cinnamon-desktop: 6.6.2 -> 6.8.1
Date: Sun, 15 Nov 2026 05:49:09 +0000
Message-ID: <588480.patch.ed6570defb25@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/ed6570defb2592f2db7b1243b0072baee4562910
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-desktop/compare/6.6.2...6.8.1
---
 .../cinnamon-desktop/bubblewrap-paths.patch   | 12 ++++++++++
 pkgs/by-name/ci/cinnamon-desktop/package.nix  | 22 +++++++++++++++----
 2 files changed, 30 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ci/cinnamon-desktop/bubblewrap-paths.patch

diff --git a/pkgs/by-name/ci/cinnamon-desktop/bubblewrap-paths.patch b/pkgs/by-name/ci/cinnamon-desktop/bubblewrap-paths.patch
new file mode 100644
index 000000000000..44781d4b4198
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-desktop/bubblewrap-paths.patch
@@ -0,0 +1,12 @@
+--- a/libcinnamon-desktop/gnome-desktop-thumbnail-script.c
++++ b/libcinnamon-desktop/gnome-desktop-thumbnail-script.c
+@@ -445,5 +445,7 @@
+   add_args (array,
+-            "bwrap",
+-            "--ro-bind", "/usr", "/usr",
++            "@bubblewrap_bin@",
++            "--ro-bind", "@storeDir@", "@storeDir@",
++            "--ro-bind-try", "/run/current-system", "/run/current-system",
++            "--ro-bind-try", "/run/opengl-driver", "/run/opengl-driver",
+             "--ro-bind-try", "/etc/ld.so.cache", "/etc/ld.so.cache",
+             NULL);
diff --git a/pkgs/by-name/ci/cinnamon-desktop/package.nix b/pkgs/by-name/ci/cinnamon-desktop/package.nix
index 2408cdeb2b78..401f1a185797 100644
--- a/pkgs/by-name/ci/cinnamon-desktop/package.nix
+++ b/pkgs/by-name/ci/cinnamon-desktop/package.nix
@@ -1,16 +1,20 @@
 {
   fetchFromGitHub,
+  bubblewrap,
+  fontconfig,
   gdk-pixbuf,
+  gettext,
   gobject-introspection,
   gtk3,
-  intltool,
   isocodes,
+  libseccomp,
   meson,
   ninja,
   pkg-config,
   pulseaudio,
   python3,
   lib,
+  replaceVars,
   stdenv,
   systemdLibs,
   xkeyboard_config,
@@ -23,15 +27,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-desktop";
-  version = "6.6.2";
+  version = "6.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-desktop";
     tag = finalAttrs.version;
-    hash = "sha256-AcUJ9anKuvUAJKaQVHbkYShmrlSHG35gV/NIkPgJojk=";
+    hash = "sha256-queTutRSY/VLOOMvw5sylfDQKpMfpXfh7sPAfPreRtc=";
   };
 
+  patches = [
+    (replaceVars ./bubblewrap-paths.patch {
+      bubblewrap_bin = "${bubblewrap}/bin/bwrap";
+      inherit (builtins) storeDir;
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
@@ -44,10 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bubblewrap
+    fontconfig
     gdk-pixbuf
     isocodes
     systemdLibs
     xkeyboard_config
+    libseccomp
     libxkbfile
     libxext
     libxrandr
@@ -58,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     python3
     wrapGAppsHook3
-    intltool
+    gettext
     pkg-config
     gobject-introspection
   ];
