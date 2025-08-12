From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libtas: Fix "Could not import symbol XIGetSelectedEvents" error on X11
Date: Tue, 12 Aug 2025 15:36:41 +0000
Message-ID: <433123.patch.6664ef393b5b@nixpkgs.nixlore.dev>
In-Reply-To: <433123@nixpkgs.nixlore.dev>
References: <433123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433123/commits/6664ef393b5b513d03a157179127df06784e4f2f
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtas/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index 4cf7e7943462..bf2ec36e9cf9 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -10,6 +10,7 @@
   ffmpeg,
   lua5_4,
   qt5,
+  xorg,
   file,
   binutils,
   makeDesktopItem,
@@ -66,6 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
           ffmpeg
         ]
       } \
+      --suffix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          xorg.libXi
+        ]
+      } \
       --set-default LIBTAS_SO_PATH $out/lib/libtas.so
   '';
 
