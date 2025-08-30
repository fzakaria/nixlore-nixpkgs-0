From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lxtask: move from lxde.lxtask
Date: Sat, 30 Aug 2025 22:36:02 +0000
Message-ID: <438741.patch.67b69746bce4@nixpkgs.nixlore.dev>
In-Reply-To: <438741@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741/commits/67b69746bce45b68533b4ce2c74366796cd19fbb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxtask/package.nix         | 54 ++++++++++++++++++++++
 pkgs/desktops/lxde/core/lxtask/default.nix | 54 ----------------------
 pkgs/desktops/lxde/default.nix             |  2 +-
 pkgs/top-level/all-packages.nix            |  1 -
 4 files changed, 55 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxtask/package.nix
 delete mode 100644 pkgs/desktops/lxde/core/lxtask/default.nix

diff --git a/pkgs/by-name/lx/lxtask/package.nix b/pkgs/by-name/lx/lxtask/package.nix
new file mode 100644
index 000000000000..4f83726c5b43
--- /dev/null
+++ b/pkgs/by-name/lx/lxtask/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  gtk3,
+  intltool,
+  libintl,
+  pkg-config,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lxtask";
+  version = "0.1.12";
+
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxtask";
+    tag = finalAttrs.version;
+    hash = "sha256-BI50jV/17jGX91rcmg98+gkoy35oNpdSSaVDLyagbIc=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    intltool
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    libintl
+  ];
+
+  configureFlags = [ "--enable-gtk3" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://lxde.sourceforge.net/";
+    description = "Lightweight and desktop independent task manager";
+    mainProgram = "lxtask";
+    longDescription = ''
+      LXTask is a lightweight task manager derived from xfce4 task manager
+      with all xfce4 dependencies removed, some bugs fixed, and some
+      improvement of UI. Although being part of LXDE, the Lightweight X11
+      Desktop Environment, it's totally desktop independent and only
+      requires pure GTK.
+    '';
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.romildo ];
+  };
+})
diff --git a/pkgs/desktops/lxde/core/lxtask/default.nix b/pkgs/desktops/lxde/core/lxtask/default.nix
deleted file mode 100644
index 4f83726c5b43..000000000000
--- a/pkgs/desktops/lxde/core/lxtask/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  gtk3,
-  intltool,
-  libintl,
-  pkg-config,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lxtask";
-  version = "0.1.12";
-
-  src = fetchFromGitHub {
-    owner = "lxde";
-    repo = "lxtask";
-    tag = finalAttrs.version;
-    hash = "sha256-BI50jV/17jGX91rcmg98+gkoy35oNpdSSaVDLyagbIc=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    intltool
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk3
-    libintl
-  ];
-
-  configureFlags = [ "--enable-gtk3" ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    homepage = "https://lxde.sourceforge.net/";
-    description = "Lightweight and desktop independent task manager";
-    mainProgram = "lxtask";
-    longDescription = ''
-      LXTask is a lightweight task manager derived from xfce4 task manager
-      with all xfce4 dependencies removed, some bugs fixed, and some
-      improvement of UI. Although being part of LXDE, the Lightweight X11
-      Desktop Environment, it's totally desktop independent and only
-      requires pure GTK.
-    '';
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-})
diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
index 82c271cbd209..9feb3cfa734e 100644
--- a/pkgs/desktops/lxde/default.nix
+++ b/pkgs/desktops/lxde/default.nix
@@ -24,6 +24,6 @@ lib.makeScope pkgs.newScope (
 
     lxsession = throw "'lxsession' has been moved to top-level."; # added 2025-08-31
 
-    lxtask = callPackage ./core/lxtask { };
+    lxtask = throw "'lxtask' has been moved to top-level."; # added 2025-08-31
   }
 )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32e309891a97..36d63518190d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14427,7 +14427,6 @@ with pkgs;
     lxappearance
     lxappearance-gtk2
     lxmenu-data
-    lxtask
     ;
 
   lxqt = recurseIntoAttrs (
