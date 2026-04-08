From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jamin: 0.95.0 -> 0.98.9-unstable-2015-01-14
Date: Wed, 08 Apr 2026 14:26:05 +0000
Message-ID: <507959.patch.7ab95c37b195@nixpkgs.nixlore.dev>
In-Reply-To: <507959@nixpkgs.nixlore.dev>
References: <507959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507959/commits/7ab95c37b1952321aa7febc0fcab4d0f7f1e4649
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jamin/fix-crash.patch | 21 +++++++++++
 pkgs/by-name/ja/jamin/package.nix     | 54 ++++++++++++++++++++-------
 2 files changed, 62 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/ja/jamin/fix-crash.patch

diff --git a/pkgs/by-name/ja/jamin/fix-crash.patch b/pkgs/by-name/ja/jamin/fix-crash.patch
new file mode 100644
index 000000000000..68bbc0f6722f
--- /dev/null
+++ b/pkgs/by-name/ja/jamin/fix-crash.patch
@@ -0,0 +1,21 @@
+From a6498278654792d46ebef4f918b8a1c7b663a2d9 Mon Sep 17 00:00:00 2001
+From: Herwig Hochleitner <herwig@bendlas.net>
+Date: Mon, 14 Apr 2025 15:11:37 +0200
+Subject: [PATCH] fix use-after-free during init
+
+---
+ src/state.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/state.c b/src/state.c
+index 6ee4099..48e0b30 100644
+--- a/src/state.c
++++ b/src/state.c
+@@ -234,6 +234,7 @@ void s_clear_history()
+     }
+     g_list_free(history);
+     history = NULL;
++    undo_pos = NULL;
+     s_history_add("Initial state");
+     undo_pos = history->next;
+     //s_restore_state((s_state *)history->data);
diff --git a/pkgs/by-name/ja/jamin/package.nix b/pkgs/by-name/ja/jamin/package.nix
index d48169a7c6ac..9b64872a07d6 100644
--- a/pkgs/by-name/ja/jamin/package.nix
+++ b/pkgs/by-name/ja/jamin/package.nix
@@ -1,44 +1,72 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
+  fetchpatch,
   fftwFloat,
-  gtk2,
+  gtk3,
   ladspaPlugins,
   libjack2,
   liblo,
   libxml2,
+  autoconf,
+  automake,
+  intltool,
+  libtool,
   makeWrapper,
   pkg-config,
   perlPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.95.0";
   pname = "jamin";
+  version = "0.98.9-unstable-2015-01-14";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/jamin/jamin-${finalAttrs.version}.tar.gz";
-    hash = "sha256-di/uiGgvJ4iORt+wE6mrXnmFM7m2dkP/HXdgUBk5uzw=";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/jamin/code";
+    rev = "199091a6e3709e2890eaf2c8b4e57c6749776cdc";
+    hash = "sha256-wiIBymvpPxY+z/nZi+dH0hXEuhO5FYQjon6VfJaTwC0=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/j/jamin/0.98.9~git20170111~199091~repack1-3/debian/patches/gcc15.patch";
+      hash = "sha256-dH0NI12Xfw9Rl7Iwm4QzDvXIHT7XzBC8Ly0lQOpDD84=";
+    })
+    # https://github.com/bendlas/jamin/commit/a6498278654792d46ebef4f918b8a1c7b663a2d9.patch
+    ./fix-crash.patch
+  ];
+
+  postPatch = ''
+    patchShebangs --build controller/xml2c.pl
+    # for whatever reason the default config file is gzipped
+    mv examples/default.jam{,.gz}
+    gunzip examples/default.jam.gz
+  '';
+
+  preConfigure = "./autogen.sh";
+
   nativeBuildInputs = [
+    autoconf
+    automake
+    intltool
+    libtool
     pkg-config
     makeWrapper
-  ];
+  ]
+  ++ (with perlPackages; [
+    perl
+    XMLParser
+  ]);
 
   buildInputs = [
     fftwFloat
-    gtk2
+    gtk3
     ladspaPlugins
     libjack2
     liblo
     libxml2
-  ]
-  ++ (with perlPackages; [
-    perl
-    XMLParser
-  ]);
+  ];
 
   # Workaround build failure on -fno-common toolchains like upstream
   # gcc-10. Otherwise build fails as:
