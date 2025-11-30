From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenn-cli: 0.2.1 -> 0.2.10
Date: Sun, 30 Nov 2025 13:21:35 +0000
Message-ID: <466567.patch.833f923551a0@nixpkgs.nixlore.dev>
In-Reply-To: <466567@nixpkgs.nixlore.dev>
References: <466567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466567/commits/833f923551a06dc863f3931d8217ee45555341b5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zenn-dev/zenn-editor/compare/0.2.1...0.2.10

Changelog: https://github.com/zenn-dev/zenn-editor/releases/tag/0.2.10
---
 pkgs/by-name/ze/zenn-cli/package.nix | 64 +++++++++-------------------
 1 file changed, 20 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/ze/zenn-cli/package.nix b/pkgs/by-name/ze/zenn-cli/package.nix
index ae11b2769124..5fd35e6cc3d5 100644
--- a/pkgs/by-name/ze/zenn-cli/package.nix
+++ b/pkgs/by-name/ze/zenn-cli/package.nix
@@ -2,70 +2,43 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchurl,
-  autoPatchelfHook,
   makeWrapper,
   nodejs,
-  pnpm_9,
+  pnpm_10,
   testers,
 }:
-let
-  go-turbo-version = "1.7.4";
-  go-turbo-srcs = {
-    x86_64-linux = fetchurl {
-      url = "https://registry.npmjs.org/turbo-linux-64/-/turbo-linux-64-${go-turbo-version}.tgz";
-      hash = "sha256-bwi+jthoDe+SEvCPPNNNv9AR8n5IA1fc4I8cnfC095Y=";
-    };
-    aarch64-linux = fetchurl {
-      url = "https://registry.npmjs.org/turbo-linux-arm64/-/turbo-linux-arm64-${go-turbo-version}.tgz";
-      hash = "sha256-j3mUd3x16tYR3QQweIB07IbCKYuKPeEkKkUHhrpHzyc=";
-    };
-  };
-  go-turbo = stdenv.mkDerivation {
-    pname = "go-turbo";
-    version = go-turbo-version;
-    src =
-      go-turbo-srcs.${stdenv.hostPlatform.system}
-        or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-    nativeBuildInputs = [ autoPatchelfHook ];
-    dontBuild = true;
-    installPhase = ''
-      install -Dm755 bin/go-turbo -t $out/bin
-    '';
-  };
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenn-cli";
-  version = "0.2.1";
+  version = "0.2.10";
 
   src = fetchFromGitHub {
     owner = "zenn-dev";
     repo = "zenn-editor";
     tag = finalAttrs.version;
-    hash = "sha256-LFbC3GXYLCgBOYBdNJRdESGb37DuGBCEL8ak1Qf9DVA=";
-    # turborepo requires .git directory
-    leaveDotGit = true;
+    hash = "sha256-H46wFDSxG5Fg9HuJOLulBXoXR+osf4gJEa+ZMUMWT5Q=";
   };
 
   nativeBuildInputs = [
     nodejs
-    pnpm_9.configHook
+    pnpm_10.configHook
     makeWrapper
   ];
 
-  pnpmDeps = pnpm_9.fetchDeps {
-    inherit (finalAttrs) pname version src;
+  pnpmWorkspaces = [ "zenn-cli..." ];
+
+  pnpmDeps = pnpm_10.fetchDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
     fetcherVersion = 1;
-    hash = "sha256-AjdXclrNl1AHJ4LXq9I5Rk6KGyDaWXW187o2uLwRy/o=";
+    hash = "sha256-QEOGL/FK0Vq8opPu7NeTTrk/rwWlMgisx+A7edMN9fw=";
   };
 
   preBuild = ''
     echo VITE_EMBED_SERVER_ORIGIN="https://embed.zenn.studio" > packages/zenn-cli/.env
-  ''
-  # replace go-turbo since the existing one can't be executed
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    cp ${go-turbo}/bin/go-turbo node_modules/.pnpm/turbo-linux-*/node_modules/turbo-linux*/bin/go-turbo
   '';
 
   buildPhase = ''
@@ -79,11 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,lib/node_modules/zenn-cli}
-    cp -r packages/zenn-cli/{dist,LICENSE,package.json,README.md} $out/lib/node_modules/zenn-cli
+    mkdir -p $out/{bin,lib/packages}
+    rm -r node_modules packages/zenn-cli/node_modules
+    pnpm install --filter=zenn-cli --prod --ignore-scripts
+    cp -r node_modules $out/lib
+    cp -r packages/zenn-cli $out/lib/packages/zenn-cli
 
     makeWrapper "${lib.getExe nodejs}" "$out/bin/zenn" \
-      --add-flags "$out/lib/node_modules/zenn-cli/dist/server/zenn.js"
+      --add-flags "$out/lib/packages/zenn-cli/dist/server/zenn.js"
 
     runHook postInstall
   '';
