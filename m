From: "Eduard Marbach" <mail@eduard-marbach.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] configarr: apply some changes
Date: Tue, 14 Oct 2025 20:42:51 +0000
Message-ID: <452059.patch.a468189f0bd6@nixpkgs.nixlore.dev>
In-Reply-To: <452059@nixpkgs.nixlore.dev>
References: <452059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452059/commits/a468189f0bd66dcd147706340b97bef91e12cc77
X-GitHub-Login: BlackDark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/configarr/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/configarr/package.nix b/pkgs/by-name/co/configarr/package.nix
index 75ee0501f259..36ddd635524f 100644
--- a/pkgs/by-name/co/configarr/package.nix
+++ b/pkgs/by-name/co/configarr/package.nix
@@ -29,11 +29,17 @@ stdenvNoCC.mkDerivation {
   pname = "configarr";
   inherit version;
 
-  src = fetchurl (systemMap.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}"));
+  src = fetchurl (systemMap.${stdenvNoCC.hostPlatform.system} or
+    (throw "Configarr does not support system: ${stdenvNoCC.hostPlatform.system}"));
+
+  dontConfigure = true;
+  dontBuild = true;
+  sourceRoot = ".";
 
   installPhase = ''
     runHook preInstall
 
+    mkdir -p $out/bin
     install -Dm755 configarr $out/bin/configarr
 
     runHook postInstall
@@ -46,6 +52,7 @@ stdenvNoCC.mkDerivation {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ BlackDark ];
     mainProgram = "configarr";
-    platforms = with lib.platforms; [ x86_64-linux aarch64-linux x86_64-darwin aarch64-darwin ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
