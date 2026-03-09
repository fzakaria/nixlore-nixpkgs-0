From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] font-ibm-type1: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:50:57 +0000
Message-ID: <498095.patch.0e62ea16daf4@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/0e62ea16daf485e7c92cb4c588a85be7629bc024
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-ibm-type1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/font-ibm-type1/package.nix b/pkgs/by-name/fo/font-ibm-type1/package.nix
index 4762f615625f..9ca6e63329c6 100644
--- a/pkgs/by-name/fo/font-ibm-type1/package.nix
+++ b/pkgs/by-name/fo/font-ibm-type1/package.nix
@@ -19,13 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ mkfontscale ];
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-font-ibm-type1" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+      version="$(list-directory-versions --pname font-ibm-type1 \
         --url https://xorg.freedesktop.org/releases/individual/font/ \
         | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version font-ibm-type1 "$version"
     '';
   };
 
