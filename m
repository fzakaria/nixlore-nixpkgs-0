From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] models-dev: restructure derivation
Date: Tue, 11 Aug 2026 14:48:59 +0000
Message-ID: <551519.patch.09e380379bf5@nixpkgs.nixlore.dev>
In-Reply-To: <551519@nixpkgs.nixlore.dev>
References: <551519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551519/commits/09e380379bf5dd25952629913f6884058db85b28
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `__structuredAtttrs` and `strictDeps` attributes
---
 pkgs/by-name/mo/models-dev/package.nix | 105 +++++++++++++------------
 1 file changed, 54 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 7afde6231388..b644a16bd0d9 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -7,75 +7,77 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-08-11";
-  src = fetchFromGitHub {
-    owner = "anomalyco";
-    repo = "models.dev";
-    rev = "4abaeb87f8c672300eb65e050d6ffc41b1d4046b";
-    hash = "sha256-ttfFpm/0hdBgCS920wf8f4ydW9UGj96SDlrP4WnwZT4=";
-  };
+  node_modules =
+    finalAttrs:
+    stdenvNoCC.mkDerivation {
+      pname = "${finalAttrs.pname}-node_modules";
+      inherit (finalAttrs) version src;
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+      ];
 
-  node_modules = stdenvNoCC.mkDerivation {
-    pname = "${pname}-node_modules";
-    inherit version src;
+      nativeBuildInputs = [
+        bun
+        writableTmpDirAsHomeHook
+      ];
 
-    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-      "GIT_PROXY_COMMAND"
-      "SOCKS_SERVER"
-    ];
+      dontConfigure = true;
 
-    nativeBuildInputs = [
-      bun
-      writableTmpDirAsHomeHook
-    ];
+      buildPhase = ''
+        runHook preBuild
 
-    dontConfigure = true;
+        bun install \
+          --cpu="*" \
+          --frozen-lockfile \
+          --ignore-scripts \
+          --no-progress \
+          --os="*"
 
-    buildPhase = ''
-      runHook preBuild
+        runHook postBuild
+      '';
 
-      bun install \
-        --cpu="*" \
-        --frozen-lockfile \
-        --ignore-scripts \
-        --no-progress \
-        --os="*"
+      installPhase = ''
+        runHook preInstall
 
-      runHook postBuild
-    '';
+        mkdir -p $out
+        find . -type d -name node_modules -exec cp -R --parents {} $out \;
 
-    installPhase = ''
-      runHook preInstall
+        runHook postInstall
+      '';
 
-      mkdir -p $out
-      find . -type d -name node_modules -exec cp -R --parents {} $out \;
+      # NOTE: Required else we get errors that our fixed-output derivation references store paths
+      dontFixup = true;
 
-      runHook postInstall
-    '';
+      outputHash = "sha256-aL2kNCYF6Y4QnEvlpQ9U5Qe+K8a1J2X7BvJqE+BnRcY=";
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+    };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "models-dev";
+  version = "sdk-v0.0.5-unstable-2026-08-11";
 
-    # NOTE: Required else we get errors that our fixed-output derivation references store paths
-    dontFixup = true;
+  __structuredAttrs = true;
+  strictDeps = true;
 
-    outputHash = "sha256-aL2kNCYF6Y4QnEvlpQ9U5Qe+K8a1J2X7BvJqE+BnRcY=";
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
+  src = fetchFromGitHub {
+    owner = "anomalyco";
+    repo = "models.dev";
+    rev = "4abaeb87f8c672300eb65e050d6ffc41b1d4046b";
+    hash = "sha256-ttfFpm/0hdBgCS920wf8f4ydW9UGj96SDlrP4WnwZT4=";
   };
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit
-    pname
-    version
-    src
-    node_modules
-    ;
 
   nativeBuildInputs = [ bun ];
 
   configurePhase = ''
     runHook preConfigure
 
-    cp -R ${node_modules}/. .
+    cp -R ${finalAttrs.passthru.node_modules}/. .
 
     runHook postConfigure
   '';
@@ -100,6 +102,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    jsonschema = "${finalAttrs.finalPackage}/dist/model-schema.json";
+    node_modules = node_modules finalAttrs;
     updateScript = nix-update-script {
       extraArgs = [
         "--version=branch"
@@ -107,7 +111,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         "node_modules"
       ];
     };
-    jsonschema = "${finalAttrs.finalPackage}/dist/model-schema.json";
   };
 
   meta = {
