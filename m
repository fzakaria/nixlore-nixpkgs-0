From: "imcvampire" <anhnq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat: claude-code-router is upgrade to 2.0.0
Date: Mon, 12 Jan 2026 17:21:23 +0000
Message-ID: <479429.patch.f478fd0f33bf@nixpkgs.nixlore.dev>
In-Reply-To: <479429@nixpkgs.nixlore.dev>
References: <479429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479429/commits/f478fd0f33bfe29cd3cdac74ff779f1555efb6e7
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/cl/claude-code-router/package.nix | 50 ++++---------------
 1 file changed, 11 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-router/package.nix b/pkgs/by-name/cl/claude-code-router/package.nix
index 4cf6bfcffe0e..40f7a347e780 100644
--- a/pkgs/by-name/cl/claude-code-router/package.nix
+++ b/pkgs/by-name/cl/claude-code-router/package.nix
@@ -17,18 +17,20 @@ let
 in
 buildNpmPackage' (finalAttrs: {
   pname = "claude-code-router";
-  version = "1.0.73";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "musistudio";
     repo = "claude-code-router";
-    rev = "a7e20325dbb2a8827db0c9ee12924bdecfa19fd9";
-    hash = "sha256-E5m5DiuCaZy8ac4bejpnyooaJ+YKc0ZqMIOhI2aOclk=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Pw+MkOr/yN3Oq88YtpHqYHNQx3AZD/UcJZ1xdcX3DZ8=";
   };
 
   postPatch = ''
-    substituteInPlace src/cli.ts \
-      --replace-fail '"node"' '"${lib.getExe nodejs}"'
+    substituteInPlace packages/cli/src/cli.ts \
+      --replace-fail 'spawn("node"' 'spawn("${lib.getExe nodejs}"'
+    substituteInPlace packages/cli/src/utils/index.ts \
+      --replace-fail 'spawn("node"' 'spawn("${lib.getExe nodejs}"'
   '';
 
   npmDeps = null;
@@ -36,7 +38,7 @@ buildNpmPackage' (finalAttrs: {
     inherit (finalAttrs) pname src;
     pnpm = pnpm';
     fetcherVersion = 2;
-    hash = "sha256-xvbw0+w6LxiQj2CpF+diVTsoKrxT8HXub1ASrGrlXR4=";
+    hash = "sha256-R2hEx77qiqAwQvTpUfKFp0NcmR9v2c4QE5K7iZ9bxEA=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +52,7 @@ buildNpmPackage' (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    esbuild src/cli.ts --bundle --platform=node --outfile=dist/cli.js
+    pnpm build
 
     runHook postBuild
   '';
@@ -60,8 +62,8 @@ buildNpmPackage' (finalAttrs: {
 
     mkdir -p $out/lib/claude-code-router/dist
     cp dist/cli.js $out/lib/claude-code-router/dist/
-    cp node_modules/tiktoken/tiktoken_bg.wasm $out/lib/claude-code-router/dist/
-    cp ${finalAttrs.passthru.ui}/index.html $out/lib/claude-code-router/dist/
+    cp dist/tiktoken_bg.wasm $out/lib/claude-code-router/dist/
+    cp dist/index.html $out/lib/claude-code-router/dist/
 
     mkdir -p $out/bin
     makeBinaryWrapper ${lib.getExe nodejs} $out/bin/ccr \
@@ -74,36 +76,6 @@ buildNpmPackage' (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-v";
 
-  passthru.ui = buildNpmPackage' (finalAttrs': {
-    pname = finalAttrs.pname + "-ui";
-    inherit (finalAttrs) version src;
-
-    sourceRoot = "${finalAttrs'.src.name}/ui";
-
-    npmDeps = null;
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs') pname src sourceRoot;
-      pnpm = pnpm';
-      fetcherVersion = 2;
-      hash = "sha256-YtOcuqhJLJYg0C8J0/THA7UfKMVHE8oN5BcJQ2zSpWQ=";
-    };
-
-    nativeBuildInputs = [
-      pnpm'
-    ];
-
-    npmConfigHook = pnpmConfigHook;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      cp dist/index.html $out/
-
-      runHook postInstall
-    '';
-  });
-
   meta = {
     description = "Tool to route Claude Code requests to different models and customize any request";
     homepage = "https://github.com/musistudio/claude-code-router";
