From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buckets: use finalAttrs
Date: Wed, 28 Oct 2026 19:11:50 +0000
Message-ID: <580198.patch.d56ab0309447@nixpkgs.nixlore.dev>
In-Reply-To: <580198@nixpkgs.nixlore.dev>
References: <580198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580198/commits/d56ab03094477c6bfea4a22d1ccd6c05709a96a0
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/bu/buckets/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
index 82926973f5dc..1dc9953d4319 100644
--- a/pkgs/by-name/bu/buckets/package.nix
+++ b/pkgs/by-name/bu/buckets/package.nix
@@ -7,7 +7,6 @@
 }:
 
 let
-
   inherit (stdenv.hostPlatform) system;
 
   platform =
@@ -25,26 +24,25 @@ let
       aarch64-linux = "sha256-Qu2YHGu0EPFaXjlUwJ7On8tOA9rqX/k8UnwADuRxoUk=";
     }
     .${system};
-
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
@@ -60,4 +58,4 @@ appimageTools.wrapType2 {
     ];
     mainProgram = "buckets";
   };
-}
+})
