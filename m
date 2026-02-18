From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/44] i3ipc-glib: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:14 +0000
Message-ID: <491803.patch.479a4ff26079@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/479a4ff2607986f6c1d34f664987a171889d9f03
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/i3ipc-glib.nix         | 52 -------------------
 pkgs/by-name/i3/i3ipc-glib/package.nix        | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/i3ipc-glib.nix
 create mode 100644 pkgs/by-name/i3/i3ipc-glib/package.nix

diff --git a/pkgs/applications/window-managers/i3/i3ipc-glib.nix b/pkgs/applications/window-managers/i3/i3ipc-glib.nix
deleted file mode 100644
index 9eaf306be52d..000000000000
--- a/pkgs/applications/window-managers/i3/i3ipc-glib.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  xorgproto,
-  libxcb,
-  autoreconfHook,
-  json-glib,
-  gtk-doc,
-  which,
-  gobject-introspection,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "i3ipc-glib";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "acrisci";
-    repo = "i3ipc-glib";
-    rev = "v${version}";
-    sha256 = "01fzvrbnzcwx0vxw29igfpza9zwzp2s7msmzb92v01z0rz0y5m0p";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    which
-    pkg-config
-    gtk-doc
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    libxcb
-    json-glib
-    xorgproto
-  ];
-
-  preAutoreconf = ''
-    gtkdocize
-  '';
-
-  meta = {
-    description = "C interface library to i3wm";
-    homepage = "https://github.com/acrisci/i3ipc-glib";
-    maintainers = with lib.maintainers; [ teto ];
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3ipc-glib/package.nix b/pkgs/by-name/i3/i3ipc-glib/package.nix
new file mode 100644
index 000000000000..9eaf306be52d
--- /dev/null
+++ b/pkgs/by-name/i3/i3ipc-glib/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  xorgproto,
+  libxcb,
+  autoreconfHook,
+  json-glib,
+  gtk-doc,
+  which,
+  gobject-introspection,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "i3ipc-glib";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "acrisci";
+    repo = "i3ipc-glib";
+    rev = "v${version}";
+    sha256 = "01fzvrbnzcwx0vxw29igfpza9zwzp2s7msmzb92v01z0rz0y5m0p";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    which
+    pkg-config
+    gtk-doc
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    libxcb
+    json-glib
+    xorgproto
+  ];
+
+  preAutoreconf = ''
+    gtkdocize
+  '';
+
+  meta = {
+    description = "C interface library to i3wm";
+    homepage = "https://github.com/acrisci/i3ipc-glib";
+    maintainers = with lib.maintainers; [ teto ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59cf0da47f4e..f5d34c499d56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3ipc-glib = callPackage ../applications/window-managers/i3/i3ipc-glib.nix { };
-
   i3lock-blur = callPackage ../applications/window-managers/i3/lock-blur.nix { };
 
   i3lock-color = callPackage ../applications/window-managers/i3/lock-color.nix { };
