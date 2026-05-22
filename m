From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] breeze-plymouth: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:37 +0000
Message-ID: <522846.patch.5ba8062162cf@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/5ba8062162cfe18e2ae3f294e19b0c9a0578e56f
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/breeze-plymouth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/breeze-plymouth/default.nix b/pkgs/kde/plasma/breeze-plymouth/default.nix
index d85dd1861a10..90146b7c9d5f 100644
--- a/pkgs/kde/plasma/breeze-plymouth/default.nix
+++ b/pkgs/kde/plasma/breeze-plymouth/default.nix
@@ -63,7 +63,7 @@ mkKdeDerivation {
     cp ${logoFile} breeze/images/${resolvedLogoName}.logo.png
 
     # conversion for 16bit taken from the breeze-plymouth readme
-    convert ${logoFile} -alpha Background -background "#000000" -fill "#000000" -flatten tmp.png
+    magick ${logoFile} -alpha Background -background "#000000" -fill "#000000" -flatten tmp.png
     pngtopnm tmp.png | pnmquant 16 | pnmtopng > breeze/images/16bit/${resolvedLogoName}.logo.png
   '';
 }
