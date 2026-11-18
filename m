From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: use finalAttrs
Date: Wed, 18 Nov 2026 21:46:58 +0000
Message-ID: <590090.patch.86c46b8d3a51@nixpkgs.nixlore.dev>
In-Reply-To: <590090@nixpkgs.nixlore.dev>
References: <590090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590090/commits/86c46b8d3a510fe1405af18b8c7b434e1ef7bfb7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunar-client/package.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index 3518fd751c71..af676f28e0cc 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "lunarclient";
   version = "3.7.36";
 
@@ -16,18 +16,14 @@ appimageTools.wrapType2 rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      wrapProgram $out/bin/lunarclient \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-      install -Dm444 ${contents}/lunarclient.desktop -t $out/share/applications/
-      install -Dm444 ${contents}/lunarclient.png -t $out/share/icons
-      substituteInPlace $out/share/applications/lunarclient.desktop \
-        --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=lunarclient'
-    '';
+  extraInstallCommands = ''
+    wrapProgram $out/bin/lunarclient \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    install -Dm444 ${finalAttrs.contents}/lunarclient.desktop -t $out/share/applications/
+    install -Dm444 ${finalAttrs.contents}/lunarclient.png -t $out/share/icons
+    substituteInPlace $out/share/applications/lunarclient.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=lunarclient'
+  '';
 
   passthru.updateScript = ./update.sh;
 
@@ -42,4 +38,4 @@ appimageTools.wrapType2 rec {
     ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
