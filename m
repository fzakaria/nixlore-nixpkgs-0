From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry-gtk2: drop
Date: Wed, 12 Aug 2026 17:33:04 +0000
Message-ID: <551957.patch.35ee04bef1a5@nixpkgs.nixlore.dev>
In-Reply-To: <551957@nixpkgs.nixlore.dev>
References: <551957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551957/commits/35ee04bef1a5cf9e2a8b0620a4c235220a8e178d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested replacement is pinentry-gnome3, as it is built on GTK 3
instead.
---
 .../services/x11/desktop-managers/xfce.nix      |  2 +-
 pkgs/tools/security/pinentry/default.nix        | 17 -----------------
 pkgs/top-level/aliases.nix                      |  1 +
 pkgs/top-level/all-packages.nix                 |  3 +--
 4 files changed, 3 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 3dcc5431e7c8..332c78b3658a 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -166,7 +166,7 @@ in
       ++ lib.optional cfg.enableScreensaver xfce4-screensaver
     ) excludePackages;
 
-    programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-gtk2;
+    programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-gnome3;
     programs.xfconf.enable = true;
     programs.thunar.enable = true;
     programs.labwc.enable = mkDefault (
diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index bbda793a4448..752805ce7009 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -12,7 +12,6 @@
   libsForQt5,
   qt6,
   ncurses,
-  gtk2,
   gcr,
   withLibsecret ? true,
   libsecret,
@@ -27,10 +26,6 @@ let
       flag = "curses";
       buildInputs = [ ncurses ];
     };
-    gtk2 = {
-      flag = "gtk2";
-      buildInputs = [ gtk2 ];
-    };
     gnome3 = {
       flag = "gnome3";
       buildInputs = [ gcr ];
@@ -93,12 +88,6 @@ let
       patches = [
         ./autoconf-ar.patch
         ./gettext-0.25.patch
-      ]
-      ++ lib.optionals (lib.elem "gtk2" buildFlavors) [
-        (fetchpatch {
-          url = "https://salsa.debian.org/debian/pinentry/raw/debian/1.1.0-1/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch";
-          sha256 = "15r1axby3fdlzz9wg5zx7miv7gqx2jy4immaw4xmmw5skiifnhfd";
-        })
       ];
 
       configureFlags = [
@@ -159,11 +148,6 @@ in
     "curses"
     "tty"
   ];
-  pinentry-gtk2 = buildPinentry "gtk2" [
-    "gtk2"
-    "curses"
-    "tty"
-  ];
   pinentry-qt5 = buildPinentry "qt5" [
     "qt5"
     "curses"
@@ -178,7 +162,6 @@ in
   pinentry-all = buildPinentry "all" [
     "curses"
     "tty"
-    "gtk2"
     "gnome3"
     "qt"
     "emacs"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 24690e20f4af..5b6756b882c5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1953,6 +1953,7 @@ mapAliases {
   pilipalax = throw "'pilipalax' has been removed from nixpkgs due to it not being maintained"; # Added 2025-07-25
   pinecone = throw "'pinecone' has been removed, as it is unmaintained and obsolete"; # Added 2026-03-31
   pinentry = throw "'pinentry' has been removed. Pick an appropriate variant like 'pinentry-curses' or 'pinentry-gnome3'"; # Converted to throw 2025-10-26
+  pinentry-gtk2 = throw "'pinentry-gtk2' has been removed as it depended on the deprecated GTK2 engine, use pinentry-gnome3 instead."; # Added 2026-08-12
   pingvin-share = throw "'pingvin-share' has been removed as it was broken and archived upstream"; # Added 2025-11-08
   pipecontrol = throw "'pipecontrol' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   piper-train = throw "piper-train is now part of the piper package using the `withTrain` override"; # Added 2025-09-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a741d12181d..f98854bd3288 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2075,7 +2075,7 @@ with pkgs;
   gnupg1 = gnupg1compat; # use config.packageOverrides if you prefer original gnupg1
 
   gnupg24 = callPackage ../tools/security/gnupg/24.nix {
-    pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
+    pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gnome3;
   };
   gnupg = gnupg24;
   gnupgMinimal = gnupg.override {
@@ -2730,7 +2730,6 @@ with pkgs;
   inherit (callPackages ../tools/security/pinentry { })
     pinentry-curses
     pinentry-emacs
-    pinentry-gtk2
     pinentry-gnome3
     pinentry-qt
     pinentry-tty
