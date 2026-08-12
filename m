From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] gst_all_1.gst-plugins-bad: update va plugin logic
Date: Wed, 12 Aug 2026 11:53:53 +0000
Message-ID: <551844.patch.3e0c01a9dd0d@nixpkgs.nixlore.dev>
In-Reply-To: <551844@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844/commits/3e0c01a9dd0d2db6ec00bd86a336d75e1abe0135
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 0320343c7979..814f71ad3cff 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -115,6 +115,9 @@
   libexif,
 }:
 
+let
+  vaSupport = gst-plugins-base.waylandEnabled && lib.meta.availableOn stdenv.hostPlatform libva;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gst-plugins-bad";
   version = "1.28.7";
@@ -233,11 +236,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals ajaSupport [
     libajantv2
   ]
-  ++ lib.optionals (gst-plugins-base.waylandEnabled && stdenv.hostPlatform.isLinux) [
-    libva # vaapi requires libva -> libdrm -> libpciaccess, which is Linux-only in nixpkgs
+  ++ lib.optionals gst-plugins-base.waylandEnabled [
     wayland
     wayland-protocols
   ]
+  ++ lib.optionals vaSupport [
+    libva
+  ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     # TODO: mjpegtools uint64_t is not compatible with guint64 on Darwin
     mjpegtools
