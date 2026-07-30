From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gkrellm: drop
Date: Thu, 30 Jul 2026 02:30:21 +0000
Message-ID: <547283.patch.34203c46d6df@nixpkgs.nixlore.dev>
In-Reply-To: <547283@nixpkgs.nixlore.dev>
References: <547283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547283/commits/34203c46d6df1c91f09063d96ee1c1790bc53b12
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

though gkrellm appears to still be maintained upstream, it has a hard
dependency on GTK2, which is being removed from Nixpkgs. it is also
unmaintained in Nixpkgs and only seems to have been kept up-to-date by
drive by r-ryantm merges.
---
 pkgs/by-name/gk/gkrellm/package.nix | 88 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/gk/gkrellm/package.nix

diff --git a/pkgs/by-name/gk/gkrellm/package.nix b/pkgs/by-name/gk/gkrellm/package.nix
deleted file mode 100644
index 60ff3c0cc037..000000000000
--- a/pkgs/by-name/gk/gkrellm/package.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  pkg-config,
-  glib,
-  gtk2,
-  libx11,
-  libsm,
-  libice,
-  which,
-  copyDesktopItems,
-  makeDesktopItem,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gkrellm";
-  version = "2.5.1";
-
-  src = fetchurl {
-    url = "https://gkrellm.srcbox.net/releases/gkrellm-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-CJ48HtOYSC5oLJkAtQTqFmphRKbJ+gQecMW7ymsXfmM=";
-  };
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    pkg-config
-    which
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gettext
-    glib
-    gtk2
-    libx11
-    libsm
-    libice
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  # Makefiles are patched to fix references to `/usr/X11R6' and to add
-  # `-lX11' to make sure libx11's store path is in the RPATH.
-  postPatch = ''
-    echo "patching makefiles..."
-    for i in Makefile src/Makefile server/Makefile
-    do
-      sed -i "$i" -e "s|/usr/X11R6|${libx11.dev}|g ; s|-lICE|-lX11 -lICE|g"
-    done
-  '';
-
-  makeFlags = [ "STRIP=-s" ];
-
-  installFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX=''"
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "gkrellm";
-      exec = "gkrellm";
-      icon = "gkrellm";
-      desktopName = "GKrellM";
-      genericName = "System monitor";
-      comment = "The GNU Krell Monitors";
-      categories = [
-        "System"
-        "Monitor"
-      ];
-    })
-  ];
-
-  meta = {
-    description = "Themeable process stack of system monitors";
-    longDescription = ''
-      GKrellM is a single process stack of system monitors which
-      supports applying themes to match its appearance to your window
-      manager, Gtk, or any other theme.
-    '';
-    homepage = "https://gkrellm.srcbox.net";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fdf28bca49b5..cc4f2b1ae83a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -958,6 +958,7 @@ mapAliases {
   gitfs = throw "'gitfs' has been removed, as it is broken and unmaintained upstream"; # Added 2026-05-22
   gitversion = throw "'gitversion' has been removed because it produced a broken build and was unmaintained"; # Added 2025-08-30
   gjay = throw "'gjay' has been removed as it is unmaintained upstream"; # Added 2025-05-25
+  gkrellm = throw "'gkrellm' has been removed as it dependend on the deprecated GTK2 engine."; # Added 2026-07-30
   glabels = throw "'glabels' has been removed because it is no longer maintained. Consider using 'glabels-qt', which is an active fork."; # Added 2025-09-16
   glaxnimate = kdePackages.glaxnimate; # Added 2025-09-17
   glew110 = warnAlias "'glew110' has been renamed to 'glew_1_10'" glew_1_10; # Added 2026-01-14
