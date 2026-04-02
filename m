From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museeks: 0.23.1 -> 0.23.4
Date: Thu, 02 Apr 2026 15:03:14 +0000
Message-ID: <506035.patch.9e3746f6b210@nixpkgs.nixlore.dev>
In-Reply-To: <506035@nixpkgs.nixlore.dev>
References: <506035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506035/commits/9e3746f6b2101a744367c9a2984a7f5375f3584c
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museeks/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/museeks/package.nix b/pkgs/by-name/mu/museeks/package.nix
index 4e22223b448a..fa4ad79e3dff 100644
--- a/pkgs/by-name/mu/museeks/package.nix
+++ b/pkgs/by-name/mu/museeks/package.nix
@@ -12,20 +12,23 @@
   dbus,
   gdk-pixbuf,
   nix-update-script,
+  wrapGAppsHook3,
+  gst_all_1,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "museeks";
-  version = "0.23.1";
+  version = "0.23.4";
 
   src = fetchurl {
     url = "https://github.com/martpie/museeks/releases/download/${finalAttrs.version}/Museeks_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-bji49ncJriDGrYoC0VYfblcGPDU66Ep+c/z9FNEXnkI=";
+    hash = "sha256-2WkWBd4opWpCcjE+uWRbDC8RPQoVvflpxbWuuNF2Z54=";
   };
 
   nativeBuildInputs = [
     dpkg
     autoPatchelfHook
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -37,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     glib
     (lib.getLib stdenv.cc.cc)
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
   ];
 
   installPhase = ''
