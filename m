From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caprine-bin: use finalAttrs
Date: Thu, 19 Nov 2026 21:54:39 +0000
Message-ID: <590621.patch.b8fc152da41b@nixpkgs.nixlore.dev>
In-Reply-To: <590621@nixpkgs.nixlore.dev>
References: <590621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590621/commits/b8fc152da41b069f35e5235c37035347565cb072
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/caprine-bin/build-from-appimage.nix       | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix b/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
index a3e617153b4e..30e020380fd9 100644
--- a/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
+++ b/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
@@ -8,19 +8,17 @@
   metaCommon ? { },
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
+  inherit pname version;
+
   src = fetchurl {
     url = "https://github.com/sindresorhus/caprine/releases/download/v${version}/Caprine-${version}.AppImage";
     name = "Caprine-${version}.AppImage";
     inherit sha256;
   };
-  extracted = appimageTools.extract { inherit pname version src; };
-in
-(appimageTools.wrapType2 {
-  inherit pname version src;
 
   passthru = {
-    inherit pname version src;
+    inherit (finalAttrs) src;
   };
 
   profile = ''
@@ -29,10 +27,10 @@ in
 
   extraInstallCommands = ''
     mkdir -p $out/share
-    "${lndir}/bin/lndir" -silent "${extracted}/usr/share" "$out/share"
-    ln -s ${extracted}/caprine.png $out/share/icons/caprine.png
+    "${lndir}/bin/lndir" -silent "${finalAttrs.contents}/usr/share" "$out/share"
+    ln -s ${finalAttrs.contents}/caprine.png $out/share/icons/caprine.png
     mkdir $out/share/applications
-    cp ${extracted}/caprine.desktop $out/share/applications/
+    cp ${finalAttrs.contents}/caprine.desktop $out/share/applications/
     substituteInPlace $out/share/applications/caprine.desktop \
         --replace AppRun caprine
   '';
