From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] buckets: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:19 +0000
Message-ID: <553377.patch.97e8e4412593@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/97e8e441259399790479d4d42acf2efe0f4870a6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buckets/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
index 82926973f5dc..7994c3e02efa 100644
--- a/pkgs/by-name/bu/buckets/package.nix
+++ b/pkgs/by-name/bu/buckets/package.nix
@@ -26,25 +26,26 @@ let
     }
     .${system};
 
+in
+appimageTools.wrapType2 (finalAttrs: {
   pname = "buckets";
   version = "0.80.0";
+
   src = fetchurl {
-    url = "https://github.com/buckets/application/releases/download/v${version}/Buckets-linux-latest-${platform}-${version}.AppImage";
+    url = "https://github.com/buckets/application/releases/download/v${finalAttrs.version}/Buckets-linux-latest-${platform}-${finalAttrs.version}.AppImage";
     inherit hash;
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
+
   extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libsodium ];
+
   extraInstallCommands = ''
     source "${makeWrapper}/nix-support/setup-hook"
     wrapProgram $out/bin/buckets
-    install -m 444 -D ${appimageContents}/buckets.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/buckets.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/buckets.desktop \
         --replace-fail 'Exec=AppRun' 'Exec=buckets'
     for size in 16 32 48 64 128 256 512; do
-        install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/''${size}x''${size}/apps/buckets.png \
+        install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/''${size}x''${size}/apps/buckets.png \
           $out/share/icons/hicolor/''${size}x''${size}/apps/buckets.png
     done
   '';
@@ -60,4 +61,4 @@ appimageTools.wrapType2 {
     ];
     mainProgram = "buckets";
   };
-}
+})
