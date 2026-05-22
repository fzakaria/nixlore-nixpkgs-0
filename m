From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/42] exactaudiocopy: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:15 +0000
Message-ID: <522846.patch.08e2a447d891@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/08e2a447d891b460f8bf512c3e89eca28cf960e9
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exactaudiocopy/package.nix | 2 +-
 pkgs/by-name/fa/fastqc/package.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exactaudiocopy/package.nix b/pkgs/by-name/ex/exactaudiocopy/package.nix
index ad012b56dea6..1e285ee52b92 100644
--- a/pkgs/by-name/ex/exactaudiocopy/package.nix
+++ b/pkgs/by-name/ex/exactaudiocopy/package.nix
@@ -47,7 +47,7 @@ let
       rm cygwin1.tar.xz
       cp -r * $out
       7z x EAC.exe
-      convert .rsrc/1033/ICON/29.ico -thumbnail 128x128 -alpha on -background none -flatten "$out/eac.ico.128.png"
+      magick .rsrc/1033/ICON/29.ico -thumbnail 128x128 -alpha on -background none -flatten "$out/eac.ico.128.png"
     '';
   };
 
diff --git a/pkgs/by-name/fa/fastqc/package.nix b/pkgs/by-name/fa/fastqc/package.nix
index 406ca4c89042..e37131d4e720 100644
--- a/pkgs/by-name/fa/fastqc/package.nix
+++ b/pkgs/by-name/fa/fastqc/package.nix
@@ -54,8 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Create desktop item
     mkdir -p $out/share/{applications,icons}
-    # Freedesktop doesn't support windows ICO files. Use imagemagick to convert it to PNG
-    convert $out/FastQC/fastqc_icon.ico $out/share/icons/fastqc.png
+    # Freedesktop doesn't support windows ICO files. Use imagemagick to magick it to PNG
+    magick $out/FastQC/fastqc_icon.ico $out/share/icons/fastqc.png
 
     runHook postInstall
   '';
