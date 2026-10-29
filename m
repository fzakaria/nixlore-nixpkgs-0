From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: 2.10.0 -> 2.12.0
Date: Thu, 29 Oct 2026 15:59:19 +0000
Message-ID: <580569.patch.3815901c1aa4@nixpkgs.nixlore.dev>
In-Reply-To: <580569@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569/commits/3815901c1aa4173327fef1e54a8eda154a0fa3ba
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aurral binds random TCP ports for metrics and share links. These can be patched upstream to retain the TCP bind restriction. cloudflared QUIC also binds a random UDP port, and currently cannot select ports by project policy, so UDP bind permissions must remain relaxed unless its transport changes to HTTP/2 or upstream adds port selection (cloudflare/cloudflared#1157).

Assisted-by: OpenAI Codex (GPT-6; GPT-6.1 Sol)
---
 nixos/modules/services/misc/aurral.nix    |   3 +-
 pkgs/by-name/au/aurral/package.json.patch |  15 ---
 pkgs/by-name/au/aurral/package.nix        | 111 ++++++++++++----------
 3 files changed, 63 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/au/aurral/package.json.patch

diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
index 06ef6af13e21..09d11c5c404d 100644
--- a/nixos/modules/services/misc/aurral.nix
+++ b/nixos/modules/services/misc/aurral.nix
@@ -129,8 +129,7 @@ in
           "AF_INET"
           "AF_INET6"
         ];
-        SocketBindDeny = "any";
-        SocketBindAllow = toString cfg.port;
+        # cloudflared's QUIC transport requires binding dynamically allocated UDP ports.
         SystemCallErrorNumber = "EPERM";
         SystemCallFilter = [
           "@system-service"
diff --git a/pkgs/by-name/au/aurral/package.json.patch b/pkgs/by-name/au/aurral/package.json.patch
deleted file mode 100644
index b8944adccce7..000000000000
--- a/pkgs/by-name/au/aurral/package.json.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/package.json b/package.json
-index 5e1328e5..0f289597 100644
---- a/package.json
-+++ b/package.json
-@@ -4,9 +4,7 @@
-   "description": "Aurral artist request manager",
-   "private": true,
-   "type": "module",
--  "engines": {
--    "node": "26.8.x"
--  },
-+  "files": ["backend/*", "frontend/dist/*", "lib/*"],
-   "workspaces": [
-     "backend",
-     "frontend"
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index ceb17c9bf615..00d5e3917a49 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -1,11 +1,15 @@
 {
   lib,
-  buildNpmPackage,
+  stdenv,
+  fetchPnpmDeps,
+  pnpm_12,
+  pnpmConfigHook,
+  cloudflared,
+  procps,
   fetchFromGitHub,
   gitMinimal,
   nix-update-script,
   nodejs_26,
-  python3,
   sqlite,
   ffmpeg,
   yt-dlp,
@@ -18,46 +22,56 @@
 }:
 
 let
-  matcherPython = python3.withPackages (ps: [ ps.beets ]);
+  pnpm = pnpm_12.override { nodejs-slim = nodejs_26; };
+  # Upstream pins a Node minor release, but Nixpkgs tracks the latest Node 26.
+  relaxNodeVersion = ''
+    substituteInPlace package.json \
+      --replace-fail '"node": "26.12.x"' '"node": "26.x"'
+  '';
 in
-buildNpmPackage (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aurral";
-  version = "2.10.0";
+  version = "2.12.0";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "lklynet";
     repo = "aurral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PNTcFtP9ajEBi3X7oofdsm5K0bN9T4MlMYA0+srFqgs=";
+    hash = "sha256-slnwPhWqQDEbtkV+gTiSHHMvOxJ4de3kR85YVdP5pO0=";
   };
 
-  # Specifies files to package leveraging npm & nix hooks. Not used by upstream.
-  patches = [
-    ./package.json.patch
-  ];
-
-  # patch needed for upstream test issues and pinned Beets version that is being deprecated see https://github.com/lklynet/aurral/pull/937
-  # TODO: remove recovery test patch after merging https://github.com/lklynet/aurral/pull/951
-  postPatch = ''
-    substituteInPlace backend/services/trackMatching/beetsClient.js \
-      --replace-fail 'const PINNED_BEETS_VERSION = "2.14.0";' \
-      'const PINNED_BEETS_VERSION = "${python3.pkgs.beets.version}";'
-    substituteInPlace .tests/track-matching/beets-client.test.js \
-      --replace-fail 'assert.equal(status.error.required, "2.14.0");' \
-      'assert.equal(status.error.required, "${python3.pkgs.beets.version}");'
-    substituteInPlace .tests/honker/background-worker-recovery.test.js \
-      --replace-fail '  assert.equal(registry?.inFlightActive, undefined);' \
-      '  assert.equal(registry?.inFlightActive, undefined); queue.cancel(jobId);'
+  # Test fixtures create executable scripts; /usr/bin/env is unavailable in the sandbox.
+  postPatch = relaxNodeVersion + ''
+    substituteInPlace .tests/share/share-links.test.ts \
+      .tests/download/ytdlp-song-search.test.ts \
+      .tests/download/ytdlp-runtime.test.ts \
+      --replace-fail '#!/usr/bin/env node' '#!${lib.getExe nodejs_26}'
   '';
 
-  npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-8GmWzjja+SYIkJa+VqkA0nmY10B/bjq7i2RR8qZBofo=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    postPatch = relaxNodeVersion;
+    fetcherVersion = 5;
+    hash = "sha256-juz5YV5Vc0N24OfSjb7iltS+iLYEKUKVOML1mPS5s+0=";
+  };
 
-  nodejs = nodejs_26;
+  nativeBuildInputs = [
+    nodejs_26
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm rebuild
+    pnpm --filter aurral-frontend run build
+    runHook postBuild
+  '';
 
-  env.AURRAL_MATCHER_PYTHON = "${matcherPython}/bin/python";
   env.VITE_APP_VERSION = finalAttrs.version;
   env.LD_LIBRARY_PATH = lib.makeLibraryPath [ sqlite ];
   env.FONTCONFIG_FILE = makeFontsConf {
@@ -67,34 +81,33 @@ buildNpmPackage (finalAttrs: {
     ];
   };
 
-  npmInstallFlags = [
-    "--include=optional"
-    "--include-workspace-root=false"
-  ];
-
-  npmBuildFlags = [ "--workspace=frontend" ];
-
   doCheck = true;
-
   nativeCheckInputs = [
     ffmpeg
     gitMinimal
+    procps
   ];
-
   checkPhase = ''
     runHook preCheck
-
-    npm test
-    npm run test:integration
-
+    pnpm test
+    pnpm run test:integration
     runHook postCheck
   '';
 
-  npmPruneFlags = [
-    "--workspace=backend"
-    "--include=optional"
-    "--include-workspace-root=false"
-  ];
+  installPhase = ''
+    runHook preInstall
+
+    # pnpm prune does not support this workspace with the packaged pnpm version.
+    # Reinstall only the root and backend production dependencies from the offline store.
+    rm -rf node_modules backend/node_modules frontend/node_modules docs/node_modules
+    pnpm install --offline --ignore-scripts --frozen-lockfile --prod \
+      --filter=aurral --filter=aurral-backend
+
+    mkdir -p $out/lib/aurral/frontend
+    cp -r package.json backend lib node_modules $out/lib/aurral/
+    cp -r frontend/dist $out/lib/aurral/frontend/
+    runHook postInstall
+  '';
 
   postInstall = ''
     mkdir $out/bin
@@ -108,21 +121,21 @@ buildNpmPackage (finalAttrs: {
     }
     export PATH=${
       lib.makeBinPath [
-        finalAttrs.nodejs
+        nodejs_26
         ffmpeg
         yt-dlp
+        cloudflared
       ]
     }\''${PATH:+:}\$PATH
     export FONTCONFIG_FILE=${finalAttrs.env.FONTCONFIG_FILE}
-    export AURRAL_MATCHER_PYTHON=${matcherPython}/bin/python
     export APP_VERSION=${finalAttrs.version}
     export NODE_ENV=production
     case "\$1" in
         resetAdminPassword)
-        exec node $out/lib/node_modules/aurral/backend/scripts/resetAdminPassword.js "\$@"
+        exec node $out/lib/aurral/backend/scripts/resetAdminPassword.ts "\$@"
         ;;
         server|"")
-        exec node $out/lib/node_modules/aurral/backend/server.js
+        exec node $out/lib/aurral/backend/server.ts
         ;;
         -h|--help|*)
         echo "Usage: (server|resetAdminPassword)"
