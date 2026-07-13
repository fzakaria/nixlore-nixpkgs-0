From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openusage: 0.6.13 -> 0.7.5
Date: Mon, 13 Jul 2026 02:10:44 +0000
Message-ID: <541284.patch.9e05d87b9feb@nixpkgs.nixlore.dev>
In-Reply-To: <541284@nixpkgs.nixlore.dev>
References: <541284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541284/commits/9e05d87b9feb965977cc5d1b1d621e028defc2ca
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openusage/package.nix | 39 ++++++++++++---------------
 1 file changed, 17 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/op/openusage/package.nix b/pkgs/by-name/op/openusage/package.nix
index 6d4326bc5d68..b5eed30695af 100644
--- a/pkgs/by-name/op/openusage/package.nix
+++ b/pkgs/by-name/op/openusage/package.nix
@@ -2,41 +2,35 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  _7zz,
   nix-update-script,
-  undmg,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openusage";
-  version = "0.6.13";
-
-  # if is aarch64 download aarch64, otherwise intel
-  src =
-    if stdenvNoCC.hostPlatform.isAarch64 then
-      fetchurl {
-        url = "https://github.com/robinebers/openusage/releases/download/v${finalAttrs.version}/OpenUsage_${finalAttrs.version}_aarch64.dmg";
-        hash = "sha256-Zfv1VAJSDHFdo2R9KgZ3TN/gu2Ua9Uleq5wNXrBBEH4=";
-      }
-    else if stdenvNoCC.hostPlatform.isx86_64 then
-      fetchurl {
-        url = "https://github.com/robinebers/openusage/releases/download/v${finalAttrs.version}/OpenUsage_${finalAttrs.version}_x64.dmg";
-        hash = "sha256-tllecJOGNUDG3GwQhjeRaNrTHVK2GPzstfiT/GanZmM=";
-      }
-    else
-      throw "Unsupported architecture";
+  version = "0.7.5";
+
+  src = fetchurl {
+    url = "https://github.com/robinebers/openusage/releases/download/v${finalAttrs.version}/OpenUsage-${finalAttrs.version}.dmg";
+    hash = "sha256-ycKm7kzOM+fv5Jhjv3JrG+oyK3LEOj9Ps7ll2Pz0T9c=";
+  };
+
+  unpackCmd = "7zz -snld x $src";
+
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = ".";
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications
-    cp -r "OpenUsage.app" $out/Applications/
+    mkdir -p $out/Applications $out/bin
+    cp -r OpenUsage.app $out/Applications/
+    ln -s $out/Applications/OpenUsage.app/Contents/MacOS/OpenUsage $out/bin/openusage
 
     runHook postInstall
   '';
 
-  nativeBuildInputs = [ undmg ];
-  sourceRoot = ".";
-
   dontBuild = true;
   dontFixup = true;
 
@@ -50,5 +44,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.darwin;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ myzel394 ];
+    mainProgram = "openusage";
   };
 })
