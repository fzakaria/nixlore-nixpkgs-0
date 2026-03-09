From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] font-misc-meltho: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:03 +0000
Message-ID: <498095.patch.6c3810ce3704@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/6c3810ce3704c9cd2c2deb0e0bc1ff42aadfbaf7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-misc-meltho/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/font-misc-meltho/package.nix b/pkgs/by-name/fo/font-misc-meltho/package.nix
index 596984a8b072..b95de8f8f4c1 100644
--- a/pkgs/by-name/fo/font-misc-meltho/package.nix
+++ b/pkgs/by-name/fo/font-misc-meltho/package.nix
@@ -19,13 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ mkfontscale ];
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-font-misc-meltho" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+      version="$(list-directory-versions --pname font-misc-meltho \
         --url https://xorg.freedesktop.org/releases/individual/font/ \
         | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version font-misc-meltho "$version"
     '';
   };
 
