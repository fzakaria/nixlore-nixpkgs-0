From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak.plugins.keycloak-discord: 0.6.1 -> 1.3.1, migrate to iForged fork
Date: Tue, 17 Mar 2026 16:27:54 +0000
Message-ID: <500762.patch.2cb18b6abe11@nixpkgs.nixlore.dev>
In-Reply-To: <500762@nixpkgs.nixlore.dev>
References: <500762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500762/commits/2cb18b6abe11077c13cdc0642325be05750dc3c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acd48e5669685961ea9bb15d7b4ee631d6f8d92f)
---
 .../ke/keycloak/keycloak-discord/default.nix  | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index 0e85c71c99a7..d5b6a06a5463 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -6,26 +6,16 @@
 }:
 maven.buildMavenPackage rec {
   pname = "keycloak-discord";
-  version = "0.6.1";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
-    owner = "wadahiro";
+    owner = "iForged";
     repo = "keycloak-discord";
     tag = "v${version}";
-    hash = "sha256-BA7x28k/aMI3VPQmEgNhKD9N34DdYqadAD/m4cxLSYg=";
+    hash = "sha256-xTGXETkE5Ct+h3mYbj3VUoQhi5Wx5oZqz3G1uN0pDns=";
   };
 
-  mvnHash =
-    let
-      mvnHashes = {
-        "aarch64-darwin" = "sha256-Or7VOZwz4NfDtb0kmHbbTYE/avAc+H8+Y6JPw+HGjxs=";
-        "x86_64-darwin" = "sha256-sX10vYlb2hWArTLZsPTcKYHHsPffQKtBxpcI42wcZZA=";
-        "aarch64-linux" = "sha256-I5qjhfAXPXMb+1SPG29t/IKH/zBQqdnu3U7dYSQhTL8=";
-        "x86_64-linux" = "sha256-uhm++MGgTN32/xbHNd+Z3Hes9Q5tl8ztIQ92LxMWKjg=";
-      };
-    in
-    mvnHashes.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  mvnHash = "sha256-zFsVRFFGrHvTFW6+Y1o2OVFaf34JgqPVv+vMAfkSOJw=";
 
   installPhase = ''
     runHook preInstall
@@ -34,7 +24,7 @@ maven.buildMavenPackage rec {
   '';
 
   meta = {
-    homepage = "https://github.com/wadahiro/keycloak-discord";
+    homepage = "https://github.com/iForged/keycloak-discord";
     description = "Keycloak Identity Provider extension for Discord";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
