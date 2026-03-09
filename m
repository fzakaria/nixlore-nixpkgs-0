From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] font-sun-misc: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:09 +0000
Message-ID: <498095.patch.557bd129345a@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/557bd129345a2e303eae85465f38e0e77ee499a2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-sun-misc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/font-sun-misc/package.nix b/pkgs/by-name/fo/font-sun-misc/package.nix
index bc8eb50a71c5..162c6b0e1e5c 100644
--- a/pkgs/by-name/fo/font-sun-misc/package.nix
+++ b/pkgs/by-name/fo/font-sun-misc/package.nix
@@ -23,13 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-font-sun-misc" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+      version="$(list-directory-versions --pname font-sun-misc \
         --url https://xorg.freedesktop.org/releases/individual/font/ \
         | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version font-sun-misc "$version"
     '';
   };
 
