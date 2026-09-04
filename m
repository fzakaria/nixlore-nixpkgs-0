From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtksourceviewmm4: drop
Date: Fri, 04 Sep 2026 20:28:42 +0000
Message-ID: <559998.patch.4f895bf6c422@nixpkgs.nixlore.dev>
In-Reply-To: <559998@nixpkgs.nixlore.dev>
References: <559998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559998/commits/4f895bf6c422539ab39d590c48622f1b3a7236f5
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of gtksourceviewmm is unused and has been unmaintained
upstream since December 2018 [1].

[1] https://gitlab.gnome.org/GNOME/gtksourceviewmm/-/tree/gtksourceviewmm-4
---
 pkgs/by-name/gt/gtksourceviewmm4/package.nix | 43 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/gt/gtksourceviewmm4/package.nix

diff --git a/pkgs/by-name/gt/gtksourceviewmm4/package.nix b/pkgs/by-name/gt/gtksourceviewmm4/package.nix
deleted file mode 100644
index 4e3bb4784f96..000000000000
--- a/pkgs/by-name/gt/gtksourceviewmm4/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtkmm3,
-  glibmm,
-  gtksourceview4,
-  gnome,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtksourceviewmm";
-  version = "3.91.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtksourceviewmm/${lib.versions.majorMinor finalAttrs.version}/gtksourceviewmm-${finalAttrs.version}.tar.xz";
-    sha256 = "088p2ch1b4fvzl9416nw3waj0pqgp31cd5zj4lx5hzzrq2afgapy";
-  };
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "gtksourceviewmm4";
-      packageName = "gtksourceviewmm";
-      versionPolicy = "none";
-    };
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  propagatedBuildInputs = [
-    glibmm
-    gtkmm3
-    gtksourceview4
-  ];
-
-  meta = {
-    platforms = lib.platforms.linux;
-    homepage = "https://gitlab.gnome.org/GNOME/gtksourceviewmm";
-    description = "C++ wrapper for gtksourceview";
-    license = lib.licenses.lgpl2;
-    teams = [ lib.teams.gnome ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f41dba7883d1..b4ed0677b065 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1113,6 +1113,7 @@ mapAliases {
   gtkmm2 = throw "'gtkmm2' has been removed as it depended on the deprecated gtk2. Consider using 'gtkmm3' or 'gtkmm4' instead."; # Added 2026-08-09
   gtkradiant = throw "'gtkradiant' has been removed, as it relies on gtk2"; # Added 2026-06-18
   gtksourceview = throw "'gtksourceview' attribute has been removed from nixpkgs. Use a 'gtksourceview*' attribute with an explicit ABI version instead."; # Added 2026-09-04
+  gtksourceviewmm4 = throw "'gtksourceviewmm4' has been removed as this version of gtksourceviewmm was unused in nixpkgs and unmaintained upstream"; # Added 2026-09-04
   gtkspell2 = throw "'gtkspell2' has been removed as it depended on the deprecated GTK2 engine. Consider using 'gtkspell3' instead"; # Added 2026-07-23
   gtuber = throw "'gtuber' has been removed due to being discontinued by upstream."; # Added 2025-12-12
   gui-for-clash = throw "'gui-for-clash' has been removed, as it is unmaintained"; # Added 2026-05-28
