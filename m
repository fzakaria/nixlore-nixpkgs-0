From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: refactor package.nix to use let-in for better readability
Date: Thu, 20 Nov 2025 13:56:20 +0000
Message-ID: <463486.patch.ca8e113f2b5a@nixpkgs.nixlore.dev>
In-Reply-To: <463486@nixpkgs.nixlore.dev>
References: <463486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463486/commits/ca8e113f2b5a3fe3a3e1cb362e30d7e38a1066f1
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 6f3972882dd6..0c76fb13dbc4 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -6,19 +6,19 @@
   nix-update-script,
   writableTmpDirAsHomeHook,
 }:
-stdenvNoCC.mkDerivation (finalAttrs: {
+let
   pname = "models-dev";
-  version = "0-unstable-2025-11-17";
+  version = "0-unstable-2025-11-20";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "0cb3e3498ba712bd31528926d2efdd26e925267b";
-    hash = "sha256-ICMR59DaqriZZmO7260iuyMjuIRJ9AYtWlzVZY0KFXw=";
+    rev = "5389818cb714afeeca30ceef3c012498bba7f709";
+    hash = "sha256-ld/bWHJPGoDO7lyXnmGCzSt1f3A/JA8azJcj0C5HT8E=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
-    pname = "models-dev-node_modules";
-    inherit (finalAttrs) version src;
+    pname = "${pname}-node_modules";
+    inherit version src;
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
       "GIT_PROXY_COMMAND"
@@ -69,13 +69,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    node_modules
+    ;
 
   nativeBuildInputs = [ bun ];
 
   configurePhase = ''
     runHook preConfigure
 
-    cp -R ${finalAttrs.node_modules}/. .
+    cp -R ${node_modules}/. .
 
     runHook postConfigure
   '';
