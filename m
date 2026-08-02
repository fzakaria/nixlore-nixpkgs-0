From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis: install MIME type definitions
Date: Sun, 02 Aug 2026 21:29:14 +0000
Message-ID: <548579.patch.3ed31dd75375@nixpkgs.nixlore.dev>
In-Reply-To: <548579@nixpkgs.nixlore.dev>
References: <548579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548579/commits/3ed31dd75375d7bf7effcefebaf77e256441303c
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #356249
---
 pkgs/applications/gis/qgis/unwrapped.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 82baf6af3594..48b111c64798 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -202,6 +202,10 @@ stdenv.mkDerivation rec {
     "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
   );
 
+  postInstall = ''
+    install -Dm644 -t "$out/share/mime/packages" "$src/debian/qgis.xml"
+  '';
+
   qtWrapperArgs = [
     "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qtbase}/${qtbase.qtPluginPrefix}/platforms"
   ];
