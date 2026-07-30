From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtk_engines: drop
Date: Thu, 30 Jul 2026 00:55:41 +0000
Message-ID: <547265.patch.fae8e21b1ec0@nixpkgs.nixlore.dev>
In-Reply-To: <547265@nixpkgs.nixlore.dev>
References: <547265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547265/commits/fae8e21b1ec02eb3797478346490123aa1b003a9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk-engnines depended on the deprecated GTK2 engine, which is being
removed from Nixpkgs. it also had no in-tree dependents other than the
now-removed paper-gtk-theme and was archived upstream
(https://gitlab.gnome.org/Archive/gtk-engines/-/commits/master) with its
last commit in April 2016.
---
 pkgs/by-name/gt/gtk_engines/package.nix | 30 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/gt/gtk_engines/package.nix

diff --git a/pkgs/by-name/gt/gtk_engines/package.nix b/pkgs/by-name/gt/gtk_engines/package.nix
deleted file mode 100644
index 67d2b4c60dc2..000000000000
--- a/pkgs/by-name/gt/gtk_engines/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  intltool,
-  gtk2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk-engines";
-  version = "2.20.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtk-engines/${lib.versions.majorMinor finalAttrs.version}/gtk-engines-${finalAttrs.version}.tar.bz2";
-    sha256 = "1db65pb0j0mijmswrvpgkdabilqd23x22d95hp5kwxvcramq1dhm";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ];
-  buildInputs = [ gtk2 ];
-
-  meta = {
-    description = "Theme engines for GTK 2";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9f8f310aff26..1aea8722510d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1044,6 +1044,7 @@ mapAliases {
   gssdp = throw "'gssdp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using `gssdp_1_6` instead"; # Added 2026-06-07
   gtdialog = throw "'gtdialog' has been removed, as it depended on GTK 2. Consider using 'yad' or 'zenity' instead."; # Added 2026-05-22
   gtk-engine-murrine = throw "'gtk-engine-murrine' has been removed, as it depended on GTK2."; # Added 2026-07-22
+  gtk_engines = throw "'gtk_engines' has been removed as it was archived upstream and depends on the deprecated GTK2 engine."; # Added 2026-07-30
   gtkcord4 = throw "'gtkcord4' has been renamed to/replaced by 'dissent'"; # Converted to throw 2025-10-27
   gtkextra = throw "'gtkextra' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   gtkgnutella = gtk-gnutella; # Added 2026-05-21
