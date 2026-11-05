From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpv-unwrapped: add libcurl support
Date: Thu, 05 Nov 2026 17:17:53 +0000
Message-ID: <583691.patch.5406d6964efe@nixpkgs.nixlore.dev>
In-Reply-To: <583691@nixpkgs.nixlore.dev>
References: <583691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583691/commits/5406d6964efed6343b220c674296cdc64edaa660
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index aa212ef71c9a..be1b21676f77 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -5,6 +5,7 @@
   alsa-lib,
   bash,
   buildPackages,
+  curl,
   docutils,
   fetchFromGitHub,
   ffmpeg,
@@ -67,6 +68,7 @@
   cacaSupport ? true,
   cddaSupport ? false,
   cmsSupport ? true,
+  curlSupport ? true,
   drmSupport ? stdenv.hostPlatform.isLinux,
   dvbinSupport ? stdenv.hostPlatform.isLinux,
   dvdnavSupport ? true,
@@ -132,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "default_library" "shared")
     (lib.mesonOption "sysconfdir" "/etc")
     (lib.mesonBool "libmpv" true)
+    (lib.mesonEnable "libcurl" curlSupport)
     (lib.mesonEnable "manpage-build" true)
     (lib.mesonEnable "cdda" cddaSupport)
     (lib.mesonEnable "dvbin" dvbinSupport)
@@ -178,6 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcdio-paranoia
   ]
   ++ lib.optionals cmsSupport [ lcms2 ]
+  ++ lib.optionals curlSupport [ curl ]
   ++ lib.optionals drmSupport [
     libdrm
     libdisplay-info
