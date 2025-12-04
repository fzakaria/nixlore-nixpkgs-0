From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: Fix build for linux desktop target.
Date: Thu, 04 Dec 2025 07:49:10 +0000
Message-ID: <467756.patch.4c4d81eb5af9@nixpkgs.nixlore.dev>
In-Reply-To: <467756@nixpkgs.nixlore.dev>
References: <467756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467756/commits/4c4d81eb5af9ade8b46fcc55819262778c96bf3e
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/wrapper.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 5a79e9f7b118..83c0b7e0be78 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -35,6 +35,7 @@
   harfbuzz,
   libepoxy,
   pango,
+  gst_all_1,
   libX11,
   xorgproto,
   libdeflate,
@@ -93,6 +94,8 @@ let
     harfbuzz
     libepoxy
     pango
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
     libX11
     libdeflate
   ];
@@ -120,6 +123,9 @@ let
   # They must be manually included.
   appStaticBuildDeps =
     (lib.optionals supportsLinuxDesktopTarget [
+      glib
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-base
       libX11
       xorgproto
       zlib
