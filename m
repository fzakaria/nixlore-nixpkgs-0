From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] font-adobe-utopia-100dpi: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:50:39 +0000
Message-ID: <498095.patch.b032d2f8705e@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/b032d2f8705e230898fd02b94acd46db13e167e0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-adobe-utopia-100dpi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/font-adobe-utopia-100dpi/package.nix b/pkgs/by-name/fo/font-adobe-utopia-100dpi/package.nix
index 1de4bd26fc0e..f38cd37c43f2 100644
--- a/pkgs/by-name/fo/font-adobe-utopia-100dpi/package.nix
+++ b/pkgs/by-name/fo/font-adobe-utopia-100dpi/package.nix
@@ -31,13 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [ "--with-fontrootdir=$(out)/share/fonts/X11" ];
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-font-adobe-utopia-100dpi" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+      version="$(list-directory-versions --pname font-adobe-utopia-100dpi \
         --url https://xorg.freedesktop.org/releases/individual/font/ \
         | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version font-adobe-utopia-100dpi "$version"
     '';
   };
 
