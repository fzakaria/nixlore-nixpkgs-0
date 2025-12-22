From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cups-docker.passthru.web: switch to bun.fetchDeps and bun.configHook
Date: Mon, 22 Dec 2025 15:49:23 +0000
Message-ID: <473341.patch.4aeca63288dd@nixpkgs.nixlore.dev>
In-Reply-To: <473341@nixpkgs.nixlore.dev>
References: <473341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473341/commits/4aeca63288dda6958a6d0f49e9b05e3faf73a5e3
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cup-docker/package.nix | 31 +++++++++++++-------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
index 02645e5b6bd2..0fd448e77c31 100644
--- a/pkgs/by-name/cu/cup-docker/package.nix
+++ b/pkgs/by-name/cu/cup-docker/package.nix
@@ -20,36 +20,37 @@ let
   web = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "${pname}-web";
     inherit version src;
-    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-      "GIT_PROXY_COMMAND"
-      "SOCKS_SERVER"
-    ];
+    bunDeps = bun.fetchDeps {
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      hash = "sha256-CzQXdx2nLHHd9Fjiu4P5V5uFuhBkpzGyTBqhlLehtIw=";
+    };
+
     sourceRoot = "${finalAttrs.src.name}/web";
     nativeBuildInputs = [
-      bun
+      bun.configHook
       nodejs-slim_latest
     ];
-    configurePhase = ''
-      runHook preConfigure
-      bun install --no-progress --frozen-lockfile
-      substituteInPlace node_modules/.bin/{vite,tsc} \
-        --replace-fail "/usr/bin/env node" "${nodejs-slim_latest}/bin/node"
-      runHook postConfigure
-    '';
+
     buildPhase = ''
       runHook preBuild
+
       bun run build
+
       runHook postBuild
     '';
     installPhase = ''
       runHook preInstall
+
       mkdir -p $out/dist
       cp -R ./dist $out
+
       runHook postInstall
     '';
-    outputHash = "sha256-Ac1PJYmTQv9XrmhmF1p77vdXh8252hz0CUKxJA+VQR4=";
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
   });
 in
 rustPlatform.buildRustPackage {
