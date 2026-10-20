From: "acmdf" <233685277+acmdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gst_all_1.gst-plugins-bad: add openni2 support
Date: Tue, 20 Oct 2026 11:36:55 +0000
Message-ID: <576363.patch.0f9476f6dc1c@nixpkgs.nixlore.dev>
In-Reply-To: <576363@nixpkgs.nixlore.dev>
References: <576363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576363/commits/0f9476f6dc1c86bc07b9514021bb690dca7bb686
X-GitHub-Login: acmdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 1b704e101443..b18f78d04268 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -111,6 +111,8 @@
   guiSupport ? true,
   gst-plugins-bad,
   apple-sdk_gstreamer,
+  openni2,
+  openni2Support ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -268,6 +270,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_gstreamer
+  ]
+  ++ lib.optionals openni2Support [
+    openni2
   ];
 
   mesonFlags = [
@@ -300,7 +305,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dmusepack=disabled"
     "-Dnvcomp=disabled"
     "-Dnvdswrapper=disabled"
-    "-Dopenni2=disabled" # not packaged in nixpkgs as of writing
     "-Dopensles=disabled" # not packaged in nixpkgs as of writing
     "-Dsvthevcenc=disabled" # required `SvtHevcEnc` library not packaged in nixpkgs as of writing
     "-Dsvtjpegxs=disabled" # not packaged in nixpkgs as of writing
@@ -318,6 +322,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Daja=${if ajaSupport then "enabled" else "disabled"}"
     "-Dmicrodns=${if microdnsSupport then "enabled" else "disabled"}"
     "-Dbluez=${if bluezSupport then "enabled" else "disabled"}"
+    (lib.mesonEnable "openni2" openni2Support)
     (lib.mesonEnable "openh264" openh264Support)
     (lib.mesonEnable "doc" enableDocumentation)
     (lib.mesonEnable "directfb" false)
