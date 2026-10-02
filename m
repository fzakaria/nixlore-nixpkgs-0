From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-26.05] katex: 0.16.27 -> 0.18.11
Date: Fri, 02 Oct 2026 17:59:26 +0000
Message-ID: <569533.patch.cff1856c1ab8@nixpkgs.nixlore.dev>
In-Reply-To: <569533@nixpkgs.nixlore.dev>
References: <569533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569533/commits/cff1856c1ab8d351f06dabcfb439d3505a018002
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #569358
---
 pkgs/by-name/ka/katex/package.nix             | 71 ++++++++++++-------
 pkgs/by-name/ka/katex/yarn-4.14-support.patch | 20 ------
 2 files changed, 46 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/ka/katex/yarn-4.14-support.patch

diff --git a/pkgs/by-name/ka/katex/package.nix b/pkgs/by-name/ka/katex/package.nix
index 9b2f5216190e..a3f1fa4fec4f 100644
--- a/pkgs/by-name/ka/katex/package.nix
+++ b/pkgs/by-name/ka/katex/package.nix
@@ -2,59 +2,62 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  yarn-berry_4,
+  pnpm_11,
+  pnpmBuildHook,
+  pnpmConfigHook,
+  fetchPnpmDeps,
   nodejs,
-  nodejs_22,
   makeBinaryWrapper,
   nix-update-script,
+  versionCheckHook,
+  runCommand,
 }:
 
 let
-  # rollup 2.x breaks on nodejs 24.15+ require.extensions regression. https://github.com/nodejs/node/issues/62786
-  yarn-berry = yarn-berry_4.override { nodejs = nodejs_22; };
+  pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "katex";
-  version = "0.16.28";
+  version = "0.18.11";
 
   src = fetchFromGitHub {
     owner = "katex";
     repo = "katex";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-M9PqzSQkMcnfuL2n/eLwxnk3E9gSEVu0t6Tahiw7niI=";
+    hash = "sha256-vxb+WIFkY0s+by3JkGDPwhoUX0rgNUvkyiniRWUdRrY=";
   };
 
-  patches = [
-    # Remove after upstream updates to Yarn 4.14
-    # https://github.com/KaTeX/KaTeX/blob/main/package.json#L58
-    ./yarn-4.14-support.patch
-  ];
-
-  offlineCache = yarn-berry.fetchYarnBerryDeps {
-    inherit (finalAttrs) src patches;
-    hash = "sha256-6DxF+TtUOqW14ivBHETUMXzDspP/54k1OzbKeIJqDAQ=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-BkjPCX8W1HEIJmluXRmIPTYmkx55OlNvH52KiJuyi9w=";
   };
 
   nativeBuildInputs = [
-    yarn-berry.yarnBerryConfigHook
-    yarn-berry
-    nodejs_22
     makeBinaryWrapper
+    nodejs
+    pnpm
+    pnpmConfigHook
+    pnpmBuildHook
   ];
 
-  buildPhase = ''
-    runHook preBuild
+  checkPhase = ''
+    runHook preCheck
 
-    yarn build
+    CI=true pnpm run test:jest
 
-    runHook postBuild
+    runHook postCheck
   '';
 
+  doCheck = true;
+
   installPhase = ''
     runHook preInstall
 
-    yarn config set nodeLinker "node-modules"
-    yarn install --mode=skip-build --inline-builds
+    CI=true pnpm --ignore-scripts --prod prune
+
+    rm -r test website fonts
     mkdir -p $out/lib/node_modules/katex/
     mkdir $out/bin
     mv * $out/lib/node_modules/katex/
@@ -65,7 +68,25 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = {
+      mathml =
+        runCommand "simple-mathml-output-test"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            echo "1+2" | katex -F mathml --output test.html
+            grep -q "<semantics><mrow><mn>1</mn><mo>+</mo><mn>2</mn></mrow>" test.html
+            touch $out
+          '';
+    };
+  };
 
   meta = {
     changelog = "https://github.com/KaTeX/KaTeX/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/ka/katex/yarn-4.14-support.patch b/pkgs/by-name/ka/katex/yarn-4.14-support.patch
deleted file mode 100644
index 1187f50502b8..000000000000
--- a/pkgs/by-name/ka/katex/yarn-4.14-support.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/.yarnrc.yml b/.yarnrc.yml
---- a/.yarnrc.yml
-+++ b/.yarnrc.yml
-@@ -1,2 +1,5 @@
- compressionLevel: mixed
- enableGlobalCache: false
-+approvedGitRepositories:
-+  - "**"
-+enableScripts: true
-diff --git a/yarn.lock b/yarn.lock
---- a/yarn.lock
-+++ b/yarn.lock
-@@ -2,6 +2,6 @@
- # Manual changes might be lost - proceed with caution!
- 
- __metadata:
--  version: 8
-+  version: 9
-   cacheKey: 10
- 
