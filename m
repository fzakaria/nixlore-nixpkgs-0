From: "samhatter" <sammyvincent2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-desktop: disabling bundled gmmlib
Date: Fri, 05 Jun 2026 18:49:12 +0000
Message-ID: <528535.patch.c37831472962@nixpkgs.nixlore.dev>
In-Reply-To: <528535@nixpkgs.nixlore.dev>
References: <528535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528535/commits/c378314729623595aeb19d833ce2b37407845f06
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 223a5f394320..5a8c5aebc3bf 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -6,6 +6,7 @@
   extraEnv ? { },
   fetchurl,
   ffmpeg_6-headless,
+  intel-gmmlib,
   lib,
   libdrm,
   libedit,
@@ -130,6 +131,9 @@ let
       rm $out/lib/libdrm.so*
       rm $out/lib/libdrm*
 
+      # remove bundled gmmlib
+      rm $out/lib/libigdgmm.so*
+
       # Keep dependencies where the version from nixpkgs is higher.
       cp usr/lib/x86_64-linux-gnu/libasound.so.2 $out/lib/libasound.so.2
       cp usr/lib/x86_64-linux-gnu/libjbig.so.0 $out/lib/libjbig.so.0
@@ -150,6 +154,7 @@ buildFHSEnv {
   inherit pname version meta;
   targetPkgs = pkgs: [
     alsa-lib
+    intel-gmmlib
     libdrm
     xkeyboard_config
   ];
