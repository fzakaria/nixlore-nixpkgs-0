From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buttercup-desktop: use finalAttrs
Date: Wed, 28 Oct 2026 19:12:17 +0000
Message-ID: <580199.patch.ef8b2acebe81@nixpkgs.nixlore.dev>
In-Reply-To: <580199@nixpkgs.nixlore.dev>
References: <580199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580199/commits/ef8b2acebe81cab45264fa78080c869273df8f9d
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/bu/buttercup-desktop/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bu/buttercup-desktop/package.nix b/pkgs/by-name/bu/buttercup-desktop/package.nix
index c79762cd6dfa..6a5da3abd576 100644
--- a/pkgs/by-name/bu/buttercup-desktop/package.nix
+++ b/pkgs/by-name/bu/buttercup-desktop/package.nix
@@ -4,26 +4,22 @@
   appimageTools,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "buttercup-desktop";
   version = "2.28.1";
+
   src = fetchurl {
-    url = "https://github.com/buttercup/buttercup-desktop/releases/download/v${version}/Buttercup-linux-x86_64.AppImage";
+    url = "https://github.com/buttercup/buttercup-desktop/releases/download/v${finalAttrs.version}/Buttercup-linux-x86_64.AppImage";
     sha256 = "sha256-iCuvs+FisYPvCmPVg1dhYMX+Lw3WmrMSRytdy6TLrxg=";
   };
-  appimageContents = appimageTools.extract { inherit pname src version; };
-
-in
-appimageTools.wrapType2 {
-  inherit pname src version;
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/buttercup.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/buttercup.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/buttercup.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
   '';
 
   meta = {
@@ -34,4 +30,4 @@ appimageTools.wrapType2 {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
