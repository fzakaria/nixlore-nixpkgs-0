From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] font-bh-ttf: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:50:47 +0000
Message-ID: <498095.patch.d3d0b8012ece@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/d3d0b8012ece45542262745bb992a7749d8a2cb2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-bh-ttf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/font-bh-ttf/package.nix b/pkgs/by-name/fo/font-bh-ttf/package.nix
index 384996e99917..b8b3504163bc 100644
--- a/pkgs/by-name/fo/font-bh-ttf/package.nix
+++ b/pkgs/by-name/fo/font-bh-ttf/package.nix
@@ -18,13 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ mkfontscale ];
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-font-bh-ttf" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+      version="$(list-directory-versions --pname font-bh-ttf \
         --url https://xorg.freedesktop.org/releases/individual/font/ \
         | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version font-bh-ttf "$version"
     '';
   };
 
