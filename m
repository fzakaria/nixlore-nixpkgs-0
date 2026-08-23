From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] katex: 0.16.28 -> 0.18.4
Date: Sun, 23 Aug 2026 11:41:27 +0000
Message-ID: <555719.patch.bb9390c72221@nixpkgs.nixlore.dev>
In-Reply-To: <555719@nixpkgs.nixlore.dev>
References: <555719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555719/commits/bb9390c7222111b7b9361adda6628bf49db7f47b
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  2 +
 pkgs/by-name/ka/katex/package.nix             | 47 ++++++++-----------
 pkgs/by-name/ka/katex/yarn-4.14-support.patch | 20 --------
 pkgs/by-name/ya/yarn-berry/package.nix        |  1 -
 4 files changed, 21 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/ka/katex/yarn-4.14-support.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 962a303c1a83..06eb182e4cdb 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -127,6 +127,8 @@
 
 - `texlive.combine` is deprecated and scheduled for removal in 27.05. Please migrate to `texliveSmall.withPackages` (see [](#sec-language-texlive-user-guide)).
 
+- `katex` has been updated from 0.16 to 0.18 and has introduced breaking changes.  See upstream changelog for details: [0.17.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.17.0), [0.18.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.18.0).
+
 - `keycloak` was updated to >= 26.7.0 and includes some breaking internal (API) changes. See the [upstream migration guide](https://www.keycloak.org/docs/latest/upgrading/#migrating-to-26-7-0) for more information.
 
 - `librest` providing 0.7 ABI was removed. `librest_1_0` providing 1.0 ABI was renamed to `librest` and `librest_1_0` was kept as an alias.
diff --git a/pkgs/by-name/ka/katex/package.nix b/pkgs/by-name/ka/katex/package.nix
index 9b2f5216190e..7a24a45e0d08 100644
--- a/pkgs/by-name/ka/katex/package.nix
+++ b/pkgs/by-name/ka/katex/package.nix
@@ -2,59 +2,50 @@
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
 }:
 
 let
-  # rollup 2.x breaks on nodejs 24.15+ require.extensions regression. https://github.com/nodejs/node/issues/62786
-  yarn-berry = yarn-berry_4.override { nodejs = nodejs_22; };
+  pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "katex";
-  version = "0.16.28";
+  version = "0.18.4";
 
   src = fetchFromGitHub {
     owner = "katex";
     repo = "katex";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-M9PqzSQkMcnfuL2n/eLwxnk3E9gSEVu0t6Tahiw7niI=";
+    hash = "sha256-Z458Crgd7o68C1pKE9qf5nJhMAs5D+uyK4nbbtJO/lg=";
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
+    hash = "sha256-9AZj9prk8vbt7qNCKo2yiKCvyvRbhfyFjdDU/+jNFiM=";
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
-
-    yarn build
-
-    runHook postBuild
-  '';
-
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
diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
index 1237c3ae9bbb..54d98e811b80 100644
--- a/pkgs/by-name/ya/yarn-berry/package.nix
+++ b/pkgs/by-name/ya/yarn-berry/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
               inherit (pkgs)
                 prettier
                 corepack
-                katex
                 ;
             }
           else
