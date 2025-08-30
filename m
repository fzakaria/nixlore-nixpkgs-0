From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lxmenu-data: move from lxde.lxmenu-data
Date: Sat, 30 Aug 2025 22:36:03 +0000
Message-ID: <438741.patch.8e217aa17eac@nixpkgs.nixlore.dev>
In-Reply-To: <438741@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741/commits/8e217aa17eac35c6e23aaafec237b470f493df7e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxmenu-data/package.nix       | 35 +++++++++++++++++++
 .../lxde/core/lxmenu-data/default.nix         | 35 -------------------
 pkgs/desktops/lxde/default.nix                |  2 +-
 pkgs/top-level/all-packages.nix               |  1 -
 4 files changed, 36 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxmenu-data/package.nix
 delete mode 100644 pkgs/desktops/lxde/core/lxmenu-data/default.nix

diff --git a/pkgs/by-name/lx/lxmenu-data/package.nix b/pkgs/by-name/lx/lxmenu-data/package.nix
new file mode 100644
index 000000000000..a1679bd8a700
--- /dev/null
+++ b/pkgs/by-name/lx/lxmenu-data/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  intltool,
+  pkg-config,
+  glib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lxmenu-data";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxmenu-data";
+    tag = finalAttrs.version;
+    hash = "sha256-5QdQ+7nzj7wDrfdt4GT8VW4+sHgZdE7h3cReY2pmcak=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    intltool
+    pkg-config
+    glib
+  ];
+
+  meta = {
+    homepage = "https://lxde.org/";
+    license = lib.licenses.gpl2;
+    description = "Freedesktop.org desktop menus for LXDE";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/lxde/core/lxmenu-data/default.nix b/pkgs/desktops/lxde/core/lxmenu-data/default.nix
deleted file mode 100644
index a1679bd8a700..000000000000
--- a/pkgs/desktops/lxde/core/lxmenu-data/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  intltool,
-  pkg-config,
-  glib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lxmenu-data";
-  version = "0.1.6";
-
-  src = fetchFromGitHub {
-    owner = "lxde";
-    repo = "lxmenu-data";
-    tag = finalAttrs.version;
-    hash = "sha256-5QdQ+7nzj7wDrfdt4GT8VW4+sHgZdE7h3cReY2pmcak=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    intltool
-    pkg-config
-    glib
-  ];
-
-  meta = {
-    homepage = "https://lxde.org/";
-    license = lib.licenses.gpl2;
-    description = "Freedesktop.org desktop menus for LXDE";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
index 9feb3cfa734e..f6fdf02f3643 100644
--- a/pkgs/desktops/lxde/default.nix
+++ b/pkgs/desktops/lxde/default.nix
@@ -16,7 +16,7 @@ lib.makeScope pkgs.newScope (
       withGtk3 = false;
     };
 
-    lxmenu-data = callPackage ./core/lxmenu-data { };
+    lxmenu-data = throw "'lxmenu-data' has been moved to top-level."; # added 2025-08-31
 
     lxpanel = throw "'lxpanel' has been moved to top-level."; # added 2025-08-31
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36d63518190d..afa7e0da07e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14426,7 +14426,6 @@ with pkgs;
   inherit (lxde)
     lxappearance
     lxappearance-gtk2
-    lxmenu-data
     ;
 
   lxqt = recurseIntoAttrs (
