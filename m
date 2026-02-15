From: "zitongcharliedeng" <zitongcharliedeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge-xt: install desktop files and icons
Date: Sun, 15 Feb 2026 19:20:28 +0000
Message-ID: <490795.patch.4a50a2d0242d@nixpkgs.nixlore.dev>
In-Reply-To: <490795@nixpkgs.nixlore.dev>
References: <490795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490795/commits/4a50a2d0242dd4fe981da3c8ffdc20262fe9a459
X-GitHub-Login: zitongcharliedeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream source tree ships .desktop files and SVG icons in
scripts/installer_linux/assets/ but they were never installed.

This adds a postInstall phase (gated on buildStandalone) that:
- Installs Surge-XT.desktop and Surge-XT-FX.desktop
- Patches their Exec paths from /usr/bin to the store path
- Installs scalable SVG icons for both applications

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/su/surge-xt/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/su/surge-xt/package.nix b/pkgs/by-name/su/surge-xt/package.nix
index 3a2e22cb5574..b00f3d86ca19 100644
--- a/pkgs/by-name/su/surge-xt/package.nix
+++ b/pkgs/by-name/su/surge-xt/package.nix
@@ -85,6 +85,22 @@ stdenv.mkDerivation (finalAttrs: {
     "-lXrandr"
   ];
 
+  postInstall = lib.optionalString buildStandalone ''
+    install -Dm644 -t $out/share/applications \
+      $src/scripts/installer_linux/assets/applications/Surge-XT.desktop \
+      $src/scripts/installer_linux/assets/applications/Surge-XT-FX.desktop
+
+    substituteInPlace $out/share/applications/Surge-XT.desktop \
+      --replace-fail '"/usr/bin/Surge XT"' "\"$out/bin/Surge XT\""
+    substituteInPlace $out/share/applications/Surge-XT-FX.desktop \
+      --replace-fail '"/usr/bin/Surge XT Effects"' "\"$out/bin/Surge XT Effects\""
+
+    install -Dm644 $src/scripts/installer_linux/assets/icons/scalable/apps/surge-xt.svg \
+      $out/share/icons/hicolor/scalable/apps/surge-xt.svg
+    install -Dm644 $src/scripts/installer_linux/assets/icons/scalable/apps/surge-xt-fx.svg \
+      $out/share/icons/hicolor/scalable/apps/surge-xt-fx.svg
+  '';
+
   passthru = {
     rev-prefix = "release_xt_";
     updateScript = gitUpdater {
