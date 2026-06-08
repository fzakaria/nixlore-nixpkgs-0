From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-local: 4.64.1 -> 4.73.0
Date: Mon, 08 Jun 2026 08:01:02 +0000
Message-ID: <529423.patch.64bc83e5e664@nixpkgs.nixlore.dev>
In-Reply-To: <529423@nixpkgs.nixlore.dev>
References: <529423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529423/commits/64bc83e5e664a06b57d5fc79d41e10342ad14277
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates gitlab-ci-local.

The upstream is using bun for their builder now. This PR includes a
custom fetcher to get the node_modules similar to other packages that
use bun.
This commit also enables strictDeps and __structuredAttrs.

Assisted-by: opencode with DeepSeek V4 Flash Free
---
 pkgs/by-name/gi/gitlab-ci-local/package.nix | 114 ++++++++++++++++----
 1 file changed, 96 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
index b37c973f62b4..2d4fcb5ad5a8 100644
--- a/pkgs/by-name/gi/gitlab-ci-local/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-local/package.nix
@@ -1,45 +1,114 @@
 {
   stdenv,
-  buildNpmPackage,
+  bun,
+  nodejs-slim,
   fetchFromGitHub,
   lib,
   nix-update-script,
-  gitlab-ci-local,
-  testers,
-  makeBinaryWrapper,
+  makeWrapper,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
   rsync,
   gitMinimal,
 }:
 
-buildNpmPackage rec {
+let
   pname = "gitlab-ci-local";
-  version = "4.64.1";
+  version = "4.73.0";
 
   src = fetchFromGitHub {
     owner = "firecow";
     repo = "gitlab-ci-local";
     rev = version;
-    hash = "sha256-scZ6KqpO/E3Ycu6Nn5o/4LaEpSAOWim8mOqpByjZlZE=";
+    hash = "sha256-gwjTnDc/JI645lLuaAz0gjIsBIxLFzJTMCsmrUKIz6U=";
   };
 
-  npmDepsHash = "sha256-IoycsUU+7o4A3d+pGQvyBvaIqg7fdvwS8Pay9MmRqM4=";
+  node_modules = stdenv.mkDerivation {
+    pname = "${pname}-node_modules";
+    inherit version src;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    dontConfigure = true;
+    dontFixup = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+      bun install --frozen-lockfile --ignore-scripts --no-progress --cpu="*" --os="*"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/node_modules
+      cp -R ./node_modules $out
+
+      runHook postInstall
+    '';
+
+    outputHash = "sha256-EDGVXMyfPVoAxpMndHI3en6R6Wz/wJ9aKmuvAVg44ww=";
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version src;
 
   nativeBuildInputs = [
-    makeBinaryWrapper
+    bun
+    makeWrapper
+    installShellFiles
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   postPatch = ''
-    # remove cleanup which runs git commands
+    # set version during build
     substituteInPlace package.json \
-      --replace-fail "npm run cleanup" "true"
+      --replace-fail "0.0.0" "${version}"
 
-    # set a script name to avoid yargs using index.js as $0
-    substituteInPlace src/handler.ts src/index.ts \
+    # set a script name to avoid yargs using the script path as $0
+    substituteInPlace src/index.ts \
       --replace-fail 'yargs(process.argv.slice(2))' 'yargs(process.argv.slice(2)).scriptName("gitlab-ci-local")'
   '';
 
-  postInstall = ''
-    wrapProgram $out/bin/gitlab-ci-local \
+  configurePhase = ''
+    runHook preConfigure
+
+    cp -R ${node_modules}/node_modules .
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bun run build:node
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D dist/index.js $out/lib/gitlab-ci-local/index.js
+
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/gitlab-ci-local \
+      --add-flags "$out/lib/gitlab-ci-local/index.js" \
       --prefix PATH : "${
         lib.makeBinPath [
           rsync
@@ -51,12 +120,21 @@ buildNpmPackage rec {
     installShellCompletion --cmd gitlab-ci-local \
       --bash <(SHELL=bash $out/bin/gitlab-ci-local --completion) \
       --zsh <(SHELL=zsh $out/bin/gitlab-ci-local --completion)
+  ''
+  + ''
+    runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = gitlab-ci-local;
+    inherit node_modules;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "node_modules"
+      ];
     };
   };
 
