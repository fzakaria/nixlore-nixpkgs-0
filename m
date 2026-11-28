From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbgate: use finalAttrs
Date: Sat, 28 Nov 2026 13:54:26 +0000
Message-ID: <594576.patch.d76731dbe5a5@nixpkgs.nixlore.dev>
In-Reply-To: <594576@nixpkgs.nixlore.dev>
References: <594576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594576/commits/d76731dbe5a5241e1c2acb9e5a1cf9015b6185bb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbgate/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/db/dbgate/package.nix b/pkgs/by-name/db/dbgate/package.nix
index 83724d22158b..9b658837188d 100644
--- a/pkgs/by-name/db/dbgate/package.nix
+++ b/pkgs/by-name/db/dbgate/package.nix
@@ -70,10 +70,7 @@ if stdenv.hostPlatform.isDarwin then
     '';
   }
 else
-  let
-    appimageContents = appimageTools.extract { inherit pname src version; };
-  in
-  appimageTools.wrapType2 {
+  appimageTools.wrapType2 (finalAttrs: {
     inherit
       pname
       version
@@ -83,9 +80,9 @@ else
       ;
 
     extraInstallCommands = ''
-      install -Dm644 ${appimageContents}/dbgate.desktop -t $out/share/applications
+      install -Dm644 ${finalAttrs.contents}/dbgate.desktop -t $out/share/applications
       substituteInPlace $out/share/applications/dbgate.desktop \
         --replace-warn "Exec=AppRun --no-sandbox" "Exec=dbgate"
-      cp -r ${appimageContents}/usr/share/icons $out/share
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share
     '';
-  }
+  })
