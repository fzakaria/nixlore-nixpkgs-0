From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hamrs: use finalAttrs
Date: Wed, 28 Oct 2026 20:30:35 +0000
Message-ID: <580224.patch.770328192156@nixpkgs.nixlore.dev>
In-Reply-To: <580224@nixpkgs.nixlore.dev>
References: <580224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580224/commits/7703281921560ea6c52c8706951162c4683d51e3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ha/hamrs/linux.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ha/hamrs/linux.nix b/pkgs/by-name/ha/hamrs/linux.nix
index b163d407f39b..fdafff6f47ff 100644
--- a/pkgs/by-name/ha/hamrs/linux.nix
+++ b/pkgs/by-name/ha/hamrs/linux.nix
@@ -18,7 +18,7 @@ let
     .${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   inherit pname version;
 
   src = fetchurl {
@@ -33,16 +33,12 @@ appimageTools.wrapType2 rec {
         or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
   };
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
-      substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-      cp -r ${contents}/usr/share/icons $out/share
-    '';
+  extraInstallCommands = ''
+    install -m 444 -D ${finalAttrs.contents}/hamrs.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/hamrs.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=hamrs'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+  '';
 
   inherit meta;
-}
+})
