From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssb-patchwork: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 11:02:46 +0000
Message-ID: <495791.patch.db2899d4e83d@nixpkgs.nixlore.dev>
In-Reply-To: <495791@nixpkgs.nixlore.dev>
References: <495791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495791/commits/db2899d4e83d2ab2d9e12cd29e9e2575c922372c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssb-patchwork/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/ssb-patchwork/package.nix b/pkgs/by-name/ss/ssb-patchwork/package.nix
index 7e4264a64e78..64c456fc7ecd 100644
--- a/pkgs/by-name/ss/ssb-patchwork/package.nix
+++ b/pkgs/by-name/ss/ssb-patchwork/package.nix
@@ -42,8 +42,8 @@ symlinkJoin {
   paths = [ binary ];
 
   postBuild = ''
-    mkdir -p $out/share/pixmaps/ $out/share/applications
-    cp ${appimage-contents}/ssb-patchwork.png $out/share/pixmaps
+    mkdir -p $out/share/applications
+    install -D ${appimage-contents}/ssb-patchwork.png -t $out/share/icons/hicolor/512x512/apps
     cp ${desktopItem}/share/applications/* $out/share/applications/
   '';
 
