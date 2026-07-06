From: =?utf-8?q?Cl=C3=A9ment_Songis?= <5clemans585@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: add gsettings-desktop-schemas to buildInputs
Date: Mon, 06 Jul 2026 20:08:14 +0000
Message-ID: <539063.patch.69ce07b85d25@nixpkgs.nixlore.dev>
In-Reply-To: <539063@nixpkgs.nixlore.dev>
References: <539063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539063/commits/69ce07b85d25aab87ec2dcf88c393461684f4625
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without gsettings-desktop-schemas in buildInputs, wrapGAppsHook3 does
not add its schemas to the wrapper's XDG_DATA_DIRS, so GTK cannot read
org.gnome.desktop.* at runtime. This breaks HiDPI scaling (tiny,
unreadable UI on Wayland) and crashes the app when opening the GTK
file chooser or Preferences.
---
 pkgs/by-name/or/orca-slicer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index d791e5de6b14..67b1e697c8be 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -22,6 +22,7 @@
   glib,
   glib-networking,
   gmp,
+  gsettings-desktop-schemas,
   gst_all_1,
   gtest,
   gtk3,
@@ -108,6 +109,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     glib
     glib-networking
     gmp
+    gsettings-desktop-schemas
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-bad
