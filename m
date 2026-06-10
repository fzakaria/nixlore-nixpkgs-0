From: "Neubulae" <neubulaeko@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ReGreet: add missing GStreamer dependencies
Date: Wed, 10 Jun 2026 10:26:05 +0000
Message-ID: <530302.patch.5c2334fb9f3d@nixpkgs.nixlore.dev>
In-Reply-To: <530302@nixpkgs.nixlore.dev>
References: <530302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530302/commits/5c2334fb9f3dfb1a9240627e6097264d8e41c2d5
X-GitHub-Login: Neubulae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add GStreamer dependencies for animated wallpapers and video playback.
---
 pkgs/by-name/re/regreet/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
index f30f2dda932a..81aad79e092d 100644
--- a/pkgs/by-name/re/regreet/package.nix
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -7,6 +7,7 @@
   accountsservice,
   dbus,
   glib,
+  gst_all_1,
   gtk4,
   pango,
   librsvg,
@@ -37,6 +38,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     glib
     gtk4
+    gst_all_1.gstreamer # Used for animated wallpapers or video playback
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-base
     pango
     librsvg
   ];
