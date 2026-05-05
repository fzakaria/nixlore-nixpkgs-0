From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/93] betaflight-configurator: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:16 +0000
Message-ID: <516961.patch.674a78075a3d@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/674a78075a3dda4409b6ba728d20821671638621
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betaflight-configurator/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index 1ef369d7f25f..697a7168a703 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   inherit pname;
   version = "10.10.0";
   src = fetchurl {
-    url = "https://github.com/betaflight/${pname}/releases/download/${version}/${pname}_${version}_linux64-portable.zip";
+    url = "https://github.com/betaflight/betaflight-configurator/releases/download/${version}/betaflight-configurator_${version}_linux64-portable.zip";
     sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08=";
   };
 
@@ -47,13 +47,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin \
-             $out/opt/${pname}
+             $out/opt/betaflight-configurator
 
-    cp -r . $out/opt/${pname}/
-    install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
+    cp -r . $out/opt/betaflight-configurator/
+    install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/betaflight-configurator.png
     cp -r ${desktopItem}/share/applications $out/share/
 
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/${pname}
+    makeWrapper ${nwjs}/bin/nw $out/bin/betaflight-configurator --add-flags $out/opt/betaflight-configurator
     runHook postInstall
   '';
 
