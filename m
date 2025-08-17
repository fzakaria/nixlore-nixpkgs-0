From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex-desktop: move libedit to buildInputs
Date: Sun, 17 Aug 2025 12:02:41 +0000
Message-ID: <434467.patch.db6926cd484d@nixpkgs.nixlore.dev>
In-Reply-To: <434467@nixpkgs.nixlore.dev>
References: <434467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434467/commits/db6926cd484d6017191623e149ae71df4cd99a37
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 25b8c50fbe13..6dae4b0a9212 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -57,6 +57,7 @@ let
     buildInputs = [
       elfutils
       ffmpeg_6-headless
+      libedit
       libpulseaudio
       libva
       libxkbcommon
@@ -106,8 +107,6 @@ let
       rm $out/lib/libdrm.so*
       rm $out/lib/libdrm*
 
-      ln -s ${libedit}/lib/libedit.so.0 $out/lib/libedit.so.2
-
       # Keep dependencies where the version from nixpkgs is higher.
       cp usr/lib/x86_64-linux-gnu/libasound.so.2 $out/lib/libasound.so.2
       cp usr/lib/x86_64-linux-gnu/libjbig.so.0 $out/lib/libjbig.so.0
