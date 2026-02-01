From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] keycloak.plugins.keycloak-discord: 0.5.0 -> 0.6.1
Date: Sun, 01 Feb 2026 20:32:55 +0000
Message-ID: <486021.patch.33b7a2f2fd6c@nixpkgs.nixlore.dev>
In-Reply-To: <486021@nixpkgs.nixlore.dev>
References: <486021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486021/commits/33b7a2f2fd6cc8dcf99487c01801480f8b60f770
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26c458685cfbbdd39dc9fdaad4eafd45298e74e9)
---
 .../ke/keycloak/keycloak-discord/default.nix  | 38 ++++++++++++-------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index 3394d910e605..be305b2ffd15 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -1,32 +1,44 @@
 {
   stdenv,
+  maven,
   lib,
-  fetchurl,
+  fetchFromGitHub,
 }:
-
-stdenv.mkDerivation rec {
+maven.buildMavenPackage rec {
   pname = "keycloak-discord";
-  version = "0.5.0";
+  version = "0.6.1";
 
-  src = fetchurl {
-    url = "https://github.com/wadahiro/keycloak-discord/releases/download/v${version}/keycloak-discord-${version}.jar";
-    hash = "sha256-radvUu2a6t0lbo5f/ADqy7+I/ONXB7/8pk2d1BtYzQA=";
+  src = fetchFromGitHub {
+    owner = "wadahiro";
+    repo = "keycloak-discord";
+    rev = "v${version}";
+    hash = "sha256-BA7x28k/aMI3VPQmEgNhKD9N34DdYqadAD/m4cxLSYg=";
   };
 
-  dontUnpack = true;
-  dontBuild = true;
+  mvnHash =
+    let
+      mvnHashes = {
+        "aarch64-darwin" = "sha256-Or7VOZwz4NfDtb0kmHbbTYE/avAc+H8+Y6JPw+HGjxs=";
+        "x86_64-darwin" = "sha256-sX10vYlb2hWArTLZsPTcKYHHsPffQKtBxpcI42wcZZA=";
+        "aarch64-linux" = "sha256-I5qjhfAXPXMb+1SPG29t/IKH/zBQqdnu3U7dYSQhTL8=";
+        "x86_64-linux" = "sha256-uhm++MGgTN32/xbHNd+Z3Hes9Q5tl8ztIQ92LxMWKjg=";
+      };
+    in
+    mvnHashes.${stdenv.hostPlatform.system};
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 "$src" "$out/keycloak-discord-$version.jar"
+    install -Dm444 target/keycloak-discord-${version}.jar "$out/keycloak-discord-${version}.jar"
     runHook postInstall
   '';
 
   meta = {
     homepage = "https://github.com/wadahiro/keycloak-discord";
-    description = "Keycloak Social Login extension for Discord";
+    description = "Keycloak Identity Provider extension for Discord";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mkg20001 ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [
+      mkg20001
+      anish
+    ];
   };
 }
