From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caido-desktop: use finalAttrs
Date: Wed, 28 Oct 2026 19:10:51 +0000
Message-ID: <580195.patch.85943e0f9944@nixpkgs.nixlore.dev>
In-Reply-To: <580195@nixpkgs.nixlore.dev>
References: <580195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580195/commits/85943e0f994485c971e70506a3f16fa86b3fd2d4
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/ca/caido-desktop/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/caido-desktop/package.nix b/pkgs/by-name/ca/caido-desktop/package.nix
index 3f3742728815..91c4ae80c617 100644
--- a/pkgs/by-name/ca/caido-desktop/package.nix
+++ b/pkgs/by-name/ca/caido-desktop/package.nix
@@ -50,9 +50,7 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
-  linux = appimageTools.wrapType2 {
+  linux = appimageTools.wrapType2 (finalAttrs: {
     inherit
       pname
       version
@@ -64,16 +62,16 @@ let
     extraPkgs = pkgs: [ pkgs.libthai ];
 
     extraInstallCommands = ''
-      install -m 444 -D ${appimageContents}/caido.desktop \
+      install -m 444 -D ${finalAttrs.contents}/caido.desktop \
         -t $out/share/applications
       substituteInPlace $out/share/applications/caido.desktop \
         --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=caido-desktop %U"
-      cp -r ${appimageContents}/usr/share/icons $out/share
-      wrapProgram $out/bin/${pname} \
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+      wrapProgram $out/bin/${finalAttrs.pname} \
         --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
     '';
-  };
+  });
 
   darwin = stdenv.mkDerivation {
     inherit
@@ -101,11 +99,10 @@ let
       mkdir -p $out/Applications/Caido.app $out/bin
       cp -R . $out/Applications/Caido.app/
       makeWrapper $out/Applications/Caido.app/Contents/MacOS/Caido \
-        $out/bin/${pname}
+        $out/bin/caido-desktop
       runHook postInstall
     '';
   };
-
 in
 if stdenv.hostPlatform.isLinux then
   linux
