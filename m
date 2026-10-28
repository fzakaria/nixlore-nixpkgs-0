From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hamrs-pro: use finalAttrs
Date: Wed, 28 Oct 2026 20:32:29 +0000
Message-ID: <580225.patch.f4a9a5e2f69b@nixpkgs.nixlore.dev>
In-Reply-To: <580225@nixpkgs.nixlore.dev>
References: <580225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580225/commits/f4a9a5e2f69b17bf1a06caed84f73e46f39b635f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ha/hamrs-pro/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ha/hamrs-pro/package.nix b/pkgs/by-name/ha/hamrs-pro/package.nix
index 6c7a8b28593f..17686c3a6d33 100644
--- a/pkgs/by-name/ha/hamrs-pro/package.nix
+++ b/pkgs/by-name/ha/hamrs-pro/package.nix
@@ -48,7 +48,7 @@ let
     ];
   };
 
-  linux = appimageTools.wrapType2 rec {
+  linux = appimageTools.wrapType2 (finalAttrs: {
     inherit
       pname
       version
@@ -57,17 +57,13 @@ let
       meta
       ;
 
-    extraInstallCommands =
-      let
-        contents = appimageTools.extract { inherit pname version src; };
-      in
-      ''
-        install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
-        substituteInPlace $out/share/applications/${pname}.desktop \
-          --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-        cp -r ${contents}/usr/share/icons $out/share
-      '';
-  };
+    extraInstallCommands = ''
+      install -m 444 -D ${finalAttrs.contents}/hamrs-pro.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/hamrs-pro.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=hamrs-pro'
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+    '';
+  });
 
   darwin = stdenvNoCC.mkDerivation {
     inherit
