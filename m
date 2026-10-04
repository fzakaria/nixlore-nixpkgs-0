From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flightdeck: fix schema search paths on NixOS
Date: Sun, 04 Oct 2026 19:35:53 +0000
Message-ID: <570251.patch.9e1e8e043c90@nixpkgs.nixlore.dev>
In-Reply-To: <570251@nixpkgs.nixlore.dev>
References: <570251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570251/commits/9e1e8e043c901c4083af875ea5364ed5fdeb3556
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flightdeck/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fl/flightdeck/package.nix b/pkgs/by-name/fl/flightdeck/package.nix
index ceba672d2153..52c1de1b8c31 100644
--- a/pkgs/by-name/fl/flightdeck/package.nix
+++ b/pkgs/by-name/fl/flightdeck/package.nix
@@ -44,6 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "FLIGHTDECK_VERSION" finalAttrs.version)
   ];
 
+  postPatch = ''
+    substituteInPlace src/caelestia/caelestiavars.cpp src/hyprland/hyprlandschema.cpp \
+      --replace-fail '/usr/share/flightdeck' "$out/share/flightdeck"
+  '';
+
+  postInstall = ''
+    ln -s share/flightdeck $out/data
+  '';
+
   preFixup = ''
     qtWrapperArgs+=(
       --prefix QML2_IMPORT_PATH : "${caelestia-shell.plugin}/${qt6.qtbase.qtQmlPrefix}:${caelestia-shell.m3shapesModule}/${qt6.qtbase.qtQmlPrefix}"
