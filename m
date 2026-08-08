From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust2alsa: drop
Date: Sat, 08 Aug 2026 18:48:31 +0000
Message-ID: <550557.patch.ea4d81ab3677@nixpkgs.nixlore.dev>
In-Reply-To: <550557@nixpkgs.nixlore.dev>
References: <550557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550557/commits/ea4d81ab3677f9e5fab0c015d72e1dcf227b3acc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relies on gtk2, and hasn't been ported to gtk3 upstream

Part of https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/fa/faust2alsa/package.nix | 30 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/fa/faust2alsa/package.nix

diff --git a/pkgs/by-name/fa/faust2alsa/package.nix b/pkgs/by-name/fa/faust2alsa/package.nix
deleted file mode 100644
index b14d65fcd119..000000000000
--- a/pkgs/by-name/fa/faust2alsa/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  faust,
-  alsa-lib,
-  atk,
-  cairo,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk2,
-  pango,
-}:
-
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2alsa";
-
-  propagatedBuildInputs = [
-    alsa-lib
-    atk
-    cairo
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gtk2
-    pango
-  ];
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5c79c740216d..f13a37397ba1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -793,6 +793,7 @@ mapAliases {
   fastfetchMinimal = warnAlias "'fastfetchMinimal' has been renamed to 'fastfetch-unwrapped'" fastfetch-unwrapped; # Added 2026-05-18
   fastJson = warnAlias "'fastJson' has been renamed to 'libfastjson'" libfastjson; # Added 2026-02-08
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
+  faust2alsa = throw "'faust2alsa' has been removed as it depends on GTK2, which is deprecated."; # Added 2026-08-08
   faustPhysicalModeling = warnAlias "'faustPhysicalModeling' has been renamed to 'faust-physicalmodeling'" faust-physicalmodeling; # Added 2026-02-08
   faustStk = throw "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'"; # Converted to throw 2025-10-27
   fbjni = throw "fbjni has been removed, as it was broken"; # Added 2025-08-25
