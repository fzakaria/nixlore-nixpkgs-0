From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spek: move to by-name
Date: Tue, 22 Jul 2025 16:13:11 +0000
Message-ID: <427490.patch.775ba62998c4@nixpkgs.nixlore.dev>
In-Reply-To: <427490@nixpkgs.nixlore.dev>
References: <427490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427490/commits/775ba62998c4d603d9a300cb04175a19f114ac0d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spek/autoconf.patch | 12 -----
 pkgs/applications/audio/spek/default.nix    | 50 ---------------------
 pkgs/by-name/sp/spek/autoconf.patch         | 12 +++++
 pkgs/by-name/sp/spek/package.nix            | 50 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 5 files changed, 62 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/audio/spek/autoconf.patch
 delete mode 100644 pkgs/applications/audio/spek/default.nix
 create mode 100644 pkgs/by-name/sp/spek/autoconf.patch
 create mode 100644 pkgs/by-name/sp/spek/package.nix

diff --git a/pkgs/applications/audio/spek/autoconf.patch b/pkgs/applications/audio/spek/autoconf.patch
deleted file mode 100644
index e566f465044d..000000000000
--- a/pkgs/applications/audio/spek/autoconf.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 5a80c6b..07c37bf 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -3,6 +3,7 @@ AC_CONFIG_SRCDIR([src/spek.cc])
- AC_CONFIG_HEADERS([config.h])
- AM_INIT_AUTOMAKE([1.11.1 foreign no-dist-gzip dist-xz serial-tests])
- AM_SILENT_RULES([yes])
-+AC_CONFIG_MACRO_DIRS([m4])
- 
- AC_LANG([C++])
- AM_PROG_AR
diff --git a/pkgs/applications/audio/spek/default.nix b/pkgs/applications/audio/spek/default.nix
deleted file mode 100644
index 721afb7766d4..000000000000
--- a/pkgs/applications/audio/spek/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  intltool,
-  pkg-config,
-  ffmpeg,
-  wxGTK32,
-  gtk3,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "spek";
-  version = "0.8.5";
-
-  src = fetchFromGitHub {
-    owner = "alexkay";
-    repo = "spek";
-    rev = "v${version}";
-    sha256 = "sha256-VYt2so2k3Rk3sLSV1Tf1G2pESYiXygrKr9Koop8ChCg=";
-  };
-
-  patches = [
-    ./autoconf.patch
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    intltool
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    ffmpeg
-    wxGTK32
-    gtk3
-  ];
-
-  meta = with lib; {
-    description = "Analyse your audio files by showing their spectrogram";
-    mainProgram = "spek";
-    homepage = "http://spek.cc/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ bjornfor ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/sp/spek/autoconf.patch b/pkgs/by-name/sp/spek/autoconf.patch
new file mode 100644
index 000000000000..e566f465044d
--- /dev/null
+++ b/pkgs/by-name/sp/spek/autoconf.patch
@@ -0,0 +1,12 @@
+diff --git a/configure.ac b/configure.ac
+index 5a80c6b..07c37bf 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -3,6 +3,7 @@ AC_CONFIG_SRCDIR([src/spek.cc])
+ AC_CONFIG_HEADERS([config.h])
+ AM_INIT_AUTOMAKE([1.11.1 foreign no-dist-gzip dist-xz serial-tests])
+ AM_SILENT_RULES([yes])
++AC_CONFIG_MACRO_DIRS([m4])
+ 
+ AC_LANG([C++])
+ AM_PROG_AR
diff --git a/pkgs/by-name/sp/spek/package.nix b/pkgs/by-name/sp/spek/package.nix
new file mode 100644
index 000000000000..0ebaefd3550f
--- /dev/null
+++ b/pkgs/by-name/sp/spek/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  intltool,
+  pkg-config,
+  ffmpeg,
+  wxGTK32,
+  gtk3,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spek";
+  version = "0.8.5";
+
+  src = fetchFromGitHub {
+    owner = "alexkay";
+    repo = "spek";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VYt2so2k3Rk3sLSV1Tf1G2pESYiXygrKr9Koop8ChCg=";
+  };
+
+  patches = [
+    ./autoconf.patch
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    intltool
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    ffmpeg
+    wxGTK32
+    gtk3
+  ];
+
+  meta = {
+    description = "Analyse your audio files by showing their spectrogram";
+    homepage = "http://spek.cc/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ bjornfor ];
+    platforms = lib.platforms.all;
+    mainProgram = "spek";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdbc642c239a..cd6cc1852054 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13758,8 +13758,6 @@ with pkgs;
 
   sonic-visualiser = libsForQt5.callPackage ../applications/audio/sonic-visualiser { };
 
-  spek = callPackage ../applications/audio/spek { };
-
   squeezelite-pulse = callPackage ../by-name/sq/squeezelite/package.nix {
     audioBackend = "pulse";
   };
