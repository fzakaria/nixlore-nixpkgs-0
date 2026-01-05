From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gtuber: remove
Date: Mon, 05 Jan 2026 14:15:54 +0000
Message-ID: <477165.patch.abb8d5c3337d@nixpkgs.nixlore.dev>
In-Reply-To: <477165@nixpkgs.nixlore.dev>
References: <477165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477165/commits/abb8d5c3337db5ea89c20183879881fa4458ce4c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit facd5effd970a92d79a5cc0ac162ecf64283e65a)
---
 pkgs/by-name/gt/gtuber/package.nix   | 56 ----------------------------
 pkgs/by-name/pi/pipeline/package.nix |  2 -
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/gt/gtuber/package.nix

diff --git a/pkgs/by-name/gt/gtuber/package.nix b/pkgs/by-name/gt/gtuber/package.nix
deleted file mode 100644
index 750c7acdd7ff..000000000000
--- a/pkgs/by-name/gt/gtuber/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  vala,
-  glib,
-  libsoup_3,
-  json-glib,
-  libxml2,
-  gst_all_1,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "gtuber";
-  version = "0-unstable-2025-01-19";
-
-  src = fetchFromGitHub {
-    owner = "Rafostar";
-    repo = "gtuber";
-    rev = "446e26668a4e01fc2ca9c261a7f1c281577e566d";
-    hash = "sha256-5Z6sID7Alm4FWl1qCQV1w5DmGsmor2vbnZUJi3Is650=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection # For g-ir-scanner
-    vala # For vapigen
-  ];
-  buildInputs = [
-    glib
-    libsoup_3
-    json-glib
-    libxml2
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-  ];
-
-  passthru = {
-    updateScript = unstableGitUpdater { };
-  };
-
-  meta = {
-    description = "GStreamer plugin for streaming videos from websites";
-    homepage = "https://rafostar.github.io/gtuber/";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ chuangzhu ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index 3895c27dcc07..6edb8ff5379d 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -20,7 +20,6 @@
   clapper-unwrapped,
   gettext,
   gst_all_1,
-  gtuber,
   glib-networking,
   gnome,
   webp-pixbuf-loader,
@@ -71,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
     gst_all_1.gst-plugins-bad
     gettext
-    gtuber
     glib-networking # For GIO_EXTRA_MODULES. Fixes "TLS support is not available"
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d4af488be4a..5c24155de07e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -701,6 +701,7 @@ mapAliases {
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   gtkcord4 = throw "'gtkcord4' has been renamed to/replaced by 'dissent'"; # Converted to throw 2025-10-27
   gtkextra = throw "'gtkextra' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
+  gtuber = throw "'gtuber' has been removed due to being discontinued by upstream."; # Added 2025-12-12
   guile-disarchive = throw "'guile-disarchive' has been renamed to/replaced by 'disarchive'"; # Converted to throw 2025-10-27
   guile-sdl = throw "guile-sdl has been removed, as it was broken"; # Added 2025-08-25
   gutenprintBin = gutenprint-bin; # Added 2025-08-21
