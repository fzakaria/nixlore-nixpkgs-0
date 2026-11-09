From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avd-fw: 0.1 -> 0.2
Date: Mon, 09 Nov 2026 13:33:16 +0000
Message-ID: <585460.patch.838c5b7beddf@nixpkgs.nixlore.dev>
In-Reply-To: <585460@nixpkgs.nixlore.dev>
References: <585460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585460/commits/838c5b7beddf1cbec2d88b391f673befe144eca1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now uses git to get version info, so need to patch that.

There's now also a meson option which allows specifying the codecs that
should be supported.

This ends up as bitflags in the firmware, is read by the kernel driver
and exposed from there.
That functionality requires at least the asahi-7.2.15-1 kernel.

I am not a lawyer, but from what I can see, while ffmpeg is able to
enable some of these patented codecs, there may be a difference here
because we are providing binaries for hardware blocks, not just software
decoders. Be conservative and only enable the free codecs by default.

(cherry picked from commit 164f05465736f9216bdc7010c84d4f369b2971aa)
---
 pkgs/by-name/av/avd-fw/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/av/avd-fw/package.nix b/pkgs/by-name/av/avd-fw/package.nix
index 98bcc545c6ec..06cd45997aae 100644
--- a/pkgs/by-name/av/avd-fw/package.nix
+++ b/pkgs/by-name/av/avd-fw/package.nix
@@ -5,11 +5,12 @@
   pkgsCross,
   meson,
   ninja,
+  codecs ? [ "all_free" ],
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "avd-fw";
-  version = "0.1";
+  version = "0.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "AsahiLinux";
     repo = "avd-fw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cq/gOgmbCg5IX0GSiS7Z5lBhpursB1Num8LSANw5fpI=";
+    hash = "sha256-ib8vn/PbBNv3BWPuWmRZ+dXEcPuJ21Wl+cynf0WPySc=";
   };
 
   nativeBuildInputs = [
@@ -27,10 +28,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     meson
   ];
 
+  postPatch = ''
+    meson rewrite kwargs set project / version '${finalAttrs.version}'
+  '';
+
+  mesonBuildType = "release";
   mesonFlags = [
     "--cross-file=arm-none-eabi-gcc.ini"
-    "--buildtype"
-    "release"
+    (lib.mesonOption "video-codecs" (lib.concatStringsSep "," codecs))
   ];
 
   meta = {
