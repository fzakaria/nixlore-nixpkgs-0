From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/44] opencode: restructure derivation
Date: Sat, 07 Nov 2026 05:36:53 +0000
Message-ID: <584289.patch.5e706138ee34@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289/commits/5e706138ee34752fc20144ae777c415b44da877f
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da99d514c7ba67b606410836d2563c1be683c464)
---
 pkgs/by-name/op/opencode/package.nix | 149 ++++++++++++++-------------
 1 file changed, 76 insertions(+), 73 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index d0b4bdaf727e..f0cc2af35997 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -14,94 +14,85 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
+let
+  node_modules =
+    finalAttrs:
+    stdenv.mkDerivation {
+      pname = "${finalAttrs.pname}-node_modules";
+      inherit (finalAttrs) version src;
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+      ];
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "opencode";
-  version = "1.18.16";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "anomalyco";
-    repo = "opencode";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-AP2W443Zk/X8j6BWfMgAEbR4BQiJgnPpr1OG6JWIprE=";
-  };
-
-  node_modules = stdenv.mkDerivation {
-    pname = "${finalAttrs.pname}-node_modules";
-    inherit (finalAttrs) version src;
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
+        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+        bun install \
+          --cpu="*" \
+          --frozen-lockfile \
+          --filter ./ \
+          --filter ./packages/app \
+          --filter ./packages/desktop \
+          --filter ./packages/opencode \
+          --filter ./packages/shared \
+          --ignore-scripts \
+          --no-progress \
+          --os="*"
 
-    buildPhase = ''
-      runHook preBuild
+        bun --bun ./nix/scripts/canonicalize-node-modules.ts
+        bun --bun ./nix/scripts/normalize-bun-binaries.ts
 
-      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-      bun install \
-        --cpu="*" \
-        --frozen-lockfile \
-        --filter ./ \
-        --filter ./packages/app \
-        --filter ./packages/desktop \
-        --filter ./packages/opencode \
-        --filter ./packages/shared \
-        --ignore-scripts \
-        --no-progress \
-        --os="*"
+        runHook postBuild
+      '';
 
-      bun --bun ./nix/scripts/canonicalize-node-modules.ts
-      bun --bun ./nix/scripts/normalize-bun-binaries.ts
+      installPhase = ''
+        runHook preInstall
 
-      runHook postBuild
-    '';
+        mkdir -p $out
+        find . -type d -name node_modules -exec cp -R --parents {} $out \;
 
-    installPhase = ''
-      runHook preInstall
+        # opencode targets only Linux and Darwin (see meta.platforms), so the
+        # Windows executables that "bun install --os=*" fetches are never
+        # executed. Dropping them keeps the output reproducible on hosts whose
+        # security endpoint agents scan the store, and removes the vulnerable
+        # bundled 7za.exe that will be quarantined.
+        find $out -type f -name '*.exe' -delete
 
-      mkdir -p $out
-      find . -type d -name node_modules -exec cp -R --parents {} $out \;
+        runHook postInstall
+      '';
 
-      # opencode targets only Linux and Darwin (see meta.platforms), so the
-      # Windows executables that "bun install --os=*" fetches are never
-      # executed. Dropping them keeps the output reproducible on hosts whose
-      # security endpoint agents scan the store, and removes the vulnerable
-      # bundled 7za.exe that will be quarantined.
-      find $out -type f -name '*.exe' -delete
+      # NOTE: Required else we get errors that our fixed-output derivation references store paths
+      dontFixup = true;
 
-      runHook postInstall
-    '';
+      outputHash = "sha256-GBLs3nXtfSeXb4jXxSNM8ElMa/e/EB4sZn3c2inHnco=";
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+    };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opencode";
+  version = "1.18.16";
 
-    # NOTE: Required else we get errors that our fixed-output derivation references store paths
-    dontFixup = true;
+  __structuredAttrs = true;
+  strictDeps = true;
 
-    outputHash = "sha256-GBLs3nXtfSeXb4jXxSNM8ElMa/e/EB4sZn3c2inHnco=";
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
+  src = fetchFromGitHub {
+    owner = "anomalyco";
+    repo = "opencode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AP2W443Zk/X8j6BWfMgAEbR4BQiJgnPpr1OG6JWIprE=";
   };
 
-  nativeBuildInputs = [
-    bun
-    nodejs
-    installShellFiles
-    makeBinaryWrapper
-    writableTmpDirAsHomeHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.sigtool
-  ];
-
   postPatch =
     # Relax Bun version check to be a warning instead of an error
     ''
@@ -118,10 +109,21 @@ stdenv.mkDerivation (finalAttrs: {
         'if (false)'
     '';
 
+  nativeBuildInputs = [
+    bun
+    nodejs
+    installShellFiles
+    makeBinaryWrapper
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool
+  ];
+
   configurePhase = ''
     runHook preConfigure
 
-    cp -R ${finalAttrs.node_modules}/. .
+    cp -R ${finalAttrs.passthru.node_modules}/. .
     patchShebangs node_modules
     patchShebangs packages/*/node_modules
 
@@ -200,6 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
       theme = "${finalAttrs.finalPackage}/share/theme.json";
       tui = "${finalAttrs.finalPackage}/share/tui.json";
     };
+    node_modules = node_modules finalAttrs;
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
