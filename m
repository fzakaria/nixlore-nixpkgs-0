From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloomrpc: use finalAttrs
Date: Tue, 27 Oct 2026 17:32:15 +0000
Message-ID: <579725.patch.8f1c7e2c98f9@nixpkgs.nixlore.dev>
In-Reply-To: <579725@nixpkgs.nixlore.dev>
References: <579725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579725/commits/8f1c7e2c98f9226f117e5379269896c7bf53f853
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/bl/bloomrpc/package.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/bl/bloomrpc/package.nix b/pkgs/by-name/bl/bloomrpc/package.nix
index 6b05050caa79..aefae5b576da 100644
--- a/pkgs/by-name/bl/bloomrpc/package.nix
+++ b/pkgs/by-name/bl/bloomrpc/package.nix
@@ -4,33 +4,26 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "bloomrpc";
   version = "1.5.3";
 
   src = fetchurl {
-    url = "https://github.com/uw-labs/${pname}/releases/download/${version}/BloomRPC-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
+    url = "https://github.com/uw-labs/${finalAttrs.pname}/releases/download/${finalAttrs.version}/BloomRPC-${finalAttrs.version}.AppImage";
+    name = "${finalAttrs.pname}-${finalAttrs.version}.AppImage";
     hash = "sha512-PebdYDpcplPN5y3mRu1mG6CXenYfYvBXNLgIGEr7ZgKnR5pIaOfJNORSNYSdagdGDb/B1sxuKfX4+4f2cqgb6Q==";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname src version;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname src version;
-
   profile = ''
     export LC_ALL=C.UTF-8
   '';
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png \
-      $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.desktop $out/share/applications/${finalAttrs.pname}.desktop
+    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.png \
+      $out/share/icons/hicolor/512x512/apps/${finalAttrs.pname}.png
+    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
@@ -44,4 +37,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ zoedsoupe ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
