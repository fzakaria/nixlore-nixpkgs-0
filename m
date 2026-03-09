From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] font-adobe-75dpi: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:50:38 +0000
Message-ID: <498095.patch.decc8d06a7be@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/decc8d06a7bee0c58a71c9150ea78109294f95d7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-adobe-75dpi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/font-adobe-75dpi/package.nix b/pkgs/by-name/fo/font-adobe-75dpi/package.nix
index 444c0f4335b6..51f1d45d606a 100644
--- a/pkgs/by-name/fo/font-adobe-75dpi/package.nix
+++ b/pkgs/by-name/fo/font-adobe-75dpi/package.nix
@@ -31,13 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [ "--with-fontrootdir=$(out)/share/fonts/X11" ];
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-font-adobe-75dpi" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+      version="$(list-directory-versions --pname font-adobe-75dpi \
         --url https://xorg.freedesktop.org/releases/individual/font/ \
         | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version font-adobe-75dpi "$version"
     '';
   };
 
