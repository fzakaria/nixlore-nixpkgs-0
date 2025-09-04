From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitcomet: 2.15.0 -> 2.19.0
Date: Thu, 04 Sep 2025 06:26:39 +0000
Message-ID: <440069.patch.f86ea87aa1dc@nixpkgs.nixlore.dev>
In-Reply-To: <440069@nixpkgs.nixlore.dev>
References: <440069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440069/commits/f86ea87aa1dcbedfef16a9418a77b9c37fe4d67d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 47 ++++++++++++----------------
 1 file changed, 20 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index 0ad83f9207b6..d0b545bb9e59 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -6,20 +6,19 @@
   fetchurl,
   desktop-file-utils,
   dpkg,
-  # webkitgtk_4_0,
-  runScript ? "BitComet",
+  runScript ? "bitcometd",
+  writeShellScript,
+  nix-update,
 }:
 
 let
   pname = "bitcomet";
-  version = "2.15.0";
+  version = "2.19.0";
 
   meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
     homepage = "https://www.bitcomet.com";
     description = "BitTorrent download client";
-    mainProgram = "BitComet";
+    mainProgram = "bitcometd";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [
@@ -46,8 +45,8 @@ let
       fetchurl {
         url = "https://download.bitcomet.com/linux/${arch}/BitComet-${version}-${arch}.deb";
         hash = selectSystem {
-          x86_64-linux = "sha256-YmcHcrqw4Ue8uyQqYcLWTYS5WYQro3kk7VLY8pfIsRQ=";
-          aarch64-linux = "sha256-Bfg20aKU90Ap8scn4eHtf451uxPfWcnQCrh5gWRQmsU=";
+          x86_64-linux = "sha256-GLAtULjPaYJVsp9eQp4gGMrtV79iEwuq41YBeJ8KM8o=";
+          aarch64-linux = "sha256-jaF8435sKlkJtXLwfUDaN1GJ8g9lCekBvEcMzHRjXAs=";
         };
       };
 
@@ -71,28 +70,22 @@ let
   };
 in
 buildFHSEnv {
-  inherit
-    pname
-    version
-    runScript
-    meta
-    ;
+  inherit pname version meta;
 
-  executableName = "BitComet";
+  executableName = "bitcometd";
 
-  targetPkgs =
-    pkgs:
-    [
-      bitcomet
-      # webkitgtk_4_0
-    ]
-    ++ appimageTools.defaultFhsEnvArgs.targetPkgs pkgs;
+  runScript = "bitcometd";
+
+  targetPkgs = pkgs: [ bitcomet ] ++ appimageTools.defaultFhsEnvArgs.targetPkgs pkgs;
 
   multiPkgs = appimageTools.defaultFhsEnvArgs.multiPkgs;
 
-  extraInstallCommands = ''
-    mkdir -p $out/share
-    ln -s ${bitcomet}/share/applications $out/share/applications
-    ln -s ${bitcomet}/share/icons $out/share/icons
-  '';
+  passthru = {
+    inherit bitcomet;
+    updateScript = writeShellScript "update-bitcomet" ''
+      latestVersion=$(curl --fail --silent https://www.cometbbs.com/t/linux%E5%86%85%E6%B5%8B%E7%89%88/88604 | grep -oP 'BitComet-\K[0-9]+\.[0-9]+\.[0-9]+(?=-x86_64\.deb)' | head -n1)
+      ${lib.getExe nix-update} pkgsCross.gnu64.bitcomet.bitcomet --version $latestVersion
+      ${lib.getExe nix-update} pkgsCross.aarch64-multiplatform.bitcomet.bitcomet --version skip
+    '';
+  };
 }
