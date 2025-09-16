From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnubik: drop
Date: Tue, 16 Sep 2025 22:49:45 +0000
Message-ID: <443591.patch.988ee7d5328b@nixpkgs.nixlore.dev>
In-Reply-To: <443591@nixpkgs.nixlore.dev>
References: <443591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443591/commits/988ee7d5328b780a9a4dff5c81896ae55cf2637d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is unmaintained and depends on GTK 2 which has been unmaintained for
a while
---
 pkgs/by-name/gn/gnubik/package.nix | 65 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnubik/package.nix

diff --git a/pkgs/by-name/gn/gnubik/package.nix b/pkgs/by-name/gn/gnubik/package.nix
deleted file mode 100644
index d801e17aaa5a..000000000000
--- a/pkgs/by-name/gn/gnubik/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  guile_2_0,
-  gettext,
-  gtk2-x11,
-  libGL,
-  libGLU,
-  gtk2,
-  gnome2,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnubik";
-  version = "2.4.3";
-
-  src = fetchurl {
-    url = "https://ftp.gnu.org/gnu/gnubik/gnubik-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Kz7Tb7W6nuyA/Yb5Tqu+hmUG9P4ZSKnXSA8iXIlIju4=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    guile_2_0
-    gettext
-    gtk2-x11
-  ];
-
-  buildInputs = [
-    libGL
-    libGLU
-    guile_2_0
-    gtk2
-    gnome2.gtkglext
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "3D Rubik's cube game";
-    longDescription = ''
-      The Gnubik program is an interactive, graphical, single player
-      puzzle. Yes, this is another implementation of the classic game
-      like that invented by Erno Rubik. You have to manipulate the
-      cube using the mouse. When each face shows only one colour, the
-      game is solved.
-
-      Gnubik is written in C and Guile. The latter allows you to
-      extend the program using the Scheme language — a simple
-      programming tool which even novice computer users can use. For
-      example, you can use Scheme to write your own automated solving
-      routines or to create patterns.
-    '';
-    homepage = "https://www.gnu.org/software/gnubik";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ yiyu ];
-    mainProgram = "gnubik";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 96f13e6f6a16..16d6fd5b9e0d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1074,6 +1074,7 @@ mapAliases {
   gmock = throw "'gmock' has been renamed to/replaced by 'gtest'"; # Converted to throw 2024-10-17
 
   gnome3 = throw "'gnome3' has been renamed to/replaced by 'gnome'"; # Converted to throw 2024-10-17
+  gnubik = throw "'gnubik' has been removed due to lack of maintainance upstream and its dependency on GTK 2"; # Added 2025-09-16
   gnufdisk = throw "'gnufdisk' has been removed due to lack of maintenance upstream"; # Added 2024-12-31
   gnuradio3_9 = throw "gnuradio3_9 has been removed because it is not compatible with the latest volk and it had no dependent packages which justified its distribution"; # Added 2024-07-28
   gnuradio3_9Minimal = throw "gnuradio3_9Minimal has been removed because it is not compatible with the latest volk and it had no dependent packages which justified its distribution"; # Added 2024-07-28
