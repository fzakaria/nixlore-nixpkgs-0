From: "user" <example@email.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coppwr: fix icon
Date: Tue, 16 Dec 2025 01:23:13 +0000
Message-ID: <471216.patch.45047ecbfd15@nixpkgs.nixlore.dev>
In-Reply-To: <471216@nixpkgs.nixlore.dev>
References: <471216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471216/commits/45047ecbfd1593e6a75b822fecd4223a89e6c9b6
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coppwr/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coppwr/package.nix b/pkgs/by-name/co/coppwr/package.nix
index 5ab615003f84..16d0110ec7d7 100644
--- a/pkgs/by-name/co/coppwr/package.nix
+++ b/pkgs/by-name/co/coppwr/package.nix
@@ -41,8 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   preBuild = ''
-    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps,metainfo}
-
     install -m 444 \
         -D $src/assets/io.github.dimtpap.coppwr.desktop \
         -t $out/share/applications
@@ -51,12 +49,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
         -t $out/share/metainfo
     install -m 444 \
         -D $src/assets/icon/scalable.svg \
-        -t $out/share/icons/hicolor/scalable/apps/io.github.dimtpap.coppwr.svg
+        $out/share/icons/hicolor/scalable/apps/io.github.dimtpap.coppwr.svg
     for size in 32 48 64 128 256 512; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
       install -m 444 \
           -D $src/assets/icon/"$size".png \
-          -t $out/share/icons/hicolor/"$size"x"$size"/apps/io.github.dimtpap.coppwr.png
+          $out/share/icons/hicolor/"$size"x"$size"/apps/io.github.dimtpap.coppwr.png
     done
   '';
 
