From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpsxdec: move icon to spec-compliant location
Date: Mon, 09 Mar 2026 21:17:14 +0000
Message-ID: <498356.patch.da246f2d97f2@nixpkgs.nixlore.dev>
In-Reply-To: <498356@nixpkgs.nixlore.dev>
References: <498356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498356/commits/da246f2d97f293b0dbe678db9f757f809452a495
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpsxdec/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jp/jpsxdec/package.nix b/pkgs/by-name/jp/jpsxdec/package.nix
index 9ccb0e1c10dd..be0543651ae7 100644
--- a/pkgs/by-name/jp/jpsxdec/package.nix
+++ b/pkgs/by-name/jp/jpsxdec/package.nix
@@ -43,7 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/share/jpsxdec
     mv _ant/release/{doc,*.jar} $out/share/jpsxdec
-    install -Dm644 src/jpsxdec/gui/icon48.png $out/share/pixmaps/jpsxdec.png
+    install -Dm644 src/jpsxdec/gui/icon16.png $out/share/icons/hicolor/16x16/apps/jpsxdec.png
+    install -Dm644 src/jpsxdec/gui/icon32.png $out/share/icons/hicolor/32x32/apps/jpsxdec.png
+    install -Dm644 src/jpsxdec/gui/icon48.png $out/share/icons/hicolor/48x48/apps/jpsxdec.png
 
     makeWrapper ${jre}/bin/java $out/bin/jpsxdec \
         --add-flags "-jar $out/share/jpsxdec/jpsxdec.jar"
