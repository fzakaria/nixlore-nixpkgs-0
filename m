From: "heyzec" <61238538+heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctpv: build on aarch64-linux and darwin
Date: Mon, 19 Jan 2026 14:57:19 +0000
Message-ID: <481650.patch.156bb716c621@nixpkgs.nixlore.dev>
In-Reply-To: <481650@nixpkgs.nixlore.dev>
References: <481650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481650/commits/156bb716c6219f5be91a57d108ab4a19b78a49e7
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctpv/package.nix | 38 ++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ct/ctpv/package.nix b/pkgs/by-name/ct/ctpv/package.nix
index b3494f54811d..d62f277f5e4c 100644
--- a/pkgs/by-name/ct/ctpv/package.nix
+++ b/pkgs/by-name/ct/ctpv/package.nix
@@ -40,24 +40,30 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  CFLAGS = [ "-fsigned-char" ];
+
   preFixup = ''
     wrapProgram $out/bin/ctpv \
       --prefix PATH ":" "${
-        lib.makeBinPath [
-          atool # for archive files
-          bat
-          chafa # for image files on Wayland
-          coreutils
-          delta # for diff files
-          ffmpeg
-          ffmpegthumbnailer
-          fontforge
-          glow # for markdown files
-          imagemagick
-          jq # for json files
-          poppler-utils # for pdf files
-          ueberzugpp # for image files on X11
-        ]
+        lib.makeBinPath (
+          [
+            atool # for archive files
+            bat
+            chafa # for image files on Wayland
+            coreutils
+            delta # for diff files
+            ffmpeg
+            ffmpegthumbnailer
+            fontforge
+            glow # for markdown files
+            imagemagick
+            jq # for json files
+            poppler-utils # for pdf files
+          ]
+          ++ (lib.optionals stdenv.isLinux [
+            ueberzugpp # for image files on X11
+          ])
+        )
       }";
   '';
 
@@ -68,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "File previewer for a terminal";
     homepage = "https://github.com/NikitaIvanovV/ctpv";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = [ lib.maintainers.wesleyjrz ];
   };
 })
