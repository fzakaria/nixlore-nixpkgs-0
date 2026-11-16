From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gst_all_1.gstreamermm: use finalAttrs, inline pname in url
Date: Mon, 16 Nov 2026 02:11:41 +0000
Message-ID: <588851.patch.8a338cf43297@nixpkgs.nixlore.dev>
In-Reply-To: <588851@nixpkgs.nixlore.dev>
References: <588851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588851/commits/8a338cf43297311f23f15aa31bdf11f981432eaa
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/gstreamermm/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
index 83bbd8541980..0251ec05a875 100644
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
@@ -11,18 +11,18 @@
   apple-sdk_gstreamer,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gstreamermm";
   version = "1.10.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gstreamermm/${lib.versions.majorMinor finalAttrs.version}/gstreamermm-${finalAttrs.version}.tar.xz";
     hash = "sha256-vlj+nvfX45JWjshegKhPRzCtv5H7A1X/fXxhZnXqjWA=";
   };
 
   patches = [
     (fetchpatch {
-      name = "${pname}-${version}.fix-build-against-glib-2.68.patch";
+      name = "gstreamermm-${finalAttrs.version}.fix-build-against-glib-2.68.patch";
       url = "https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/37116547fb5f9066978e39b4cf9f79f2154ad425.patch";
       hash = "sha256-YHtmOiOl4POwas3eWHsew3IyGK7Aq22MweBm3JPwyBM=";
     })
@@ -68,4 +68,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ romildo ];
   };
 
-}
+})
