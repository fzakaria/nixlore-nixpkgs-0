From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tests.pnpm: rename pnpm_11 test to pnpm_11_v3
Date: Thu, 21 May 2026 15:59:52 +0000
Message-ID: <522703.patch.f09853e8b794@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703/commits/f09853e8b794e011bf2d24fef85a5cc0335a8911
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the fetcher version explicit in the test name in preparation for
adding a v4 test.

Assisted-by: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/test/pnpm/default.nix                   |  2 +-
 pkgs/test/pnpm/pnpm_11/default.nix           | 60 --------------------
 pkgs/test/pnpm/pnpm_11/src/.gitignore        |  2 -
 pkgs/test/pnpm/pnpm_11/src/index.ts          |  1 -
 pkgs/test/pnpm/pnpm_11/src/package.json      | 20 -------
 pkgs/test/pnpm/pnpm_11/src/pnpm-lock.yaml    | 39 -------------
 pkgs/test/pnpm/pnpm_11/src/tsconfig.json     | 13 -----
 pkgs/test/pnpm/pnpm_11_v3/default.nix        | 60 ++++++++++++++++++++
 pkgs/test/pnpm/pnpm_11_v3/src/.gitignore     |  2 +
 pkgs/test/pnpm/pnpm_11_v3/src/index.ts       |  1 +
 pkgs/test/pnpm/pnpm_11_v3/src/package.json   | 20 +++++++
 pkgs/test/pnpm/pnpm_11_v3/src/pnpm-lock.yaml | 39 +++++++++++++
 pkgs/test/pnpm/pnpm_11_v3/src/tsconfig.json  | 13 +++++
 13 files changed, 136 insertions(+), 136 deletions(-)
 delete mode 100644 pkgs/test/pnpm/pnpm_11/default.nix
 delete mode 100644 pkgs/test/pnpm/pnpm_11/src/.gitignore
 delete mode 100644 pkgs/test/pnpm/pnpm_11/src/index.ts
 delete mode 100644 pkgs/test/pnpm/pnpm_11/src/package.json
 delete mode 100644 pkgs/test/pnpm/pnpm_11/src/pnpm-lock.yaml
 delete mode 100644 pkgs/test/pnpm/pnpm_11/src/tsconfig.json
 create mode 100644 pkgs/test/pnpm/pnpm_11_v3/default.nix
 create mode 100644 pkgs/test/pnpm/pnpm_11_v3/src/.gitignore
 create mode 100644 pkgs/test/pnpm/pnpm_11_v3/src/index.ts
 create mode 100644 pkgs/test/pnpm/pnpm_11_v3/src/package.json
 create mode 100644 pkgs/test/pnpm/pnpm_11_v3/src/pnpm-lock.yaml
 create mode 100644 pkgs/test/pnpm/pnpm_11_v3/src/tsconfig.json

diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 8cc5708ec735..00ec222b9453 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -2,5 +2,5 @@
 {
   pnpm-empty-lockfile = callPackage ./pnpm-empty-lockfile { };
   pnpm-fixup-state-db = callPackage ./pnpm-fixup-state-db { };
-  pnpm_11 = callPackage ./pnpm_11 { };
+  pnpm_11_v3 = callPackage ./pnpm_11_v3 { };
 }
diff --git a/pkgs/test/pnpm/pnpm_11/default.nix b/pkgs/test/pnpm/pnpm_11/default.nix
deleted file mode 100644
index fed05255ff0b..000000000000
--- a/pkgs/test/pnpm/pnpm_11/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  fetchPnpmDeps,
-  lib,
-  makeShellWrapper,
-  nodejs,
-  pnpmConfigHook,
-  pnpm_11,
-  stdenv,
-  testers,
-}:
-let
-  pnpm = pnpm_11;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pnpm-test";
-  inherit (pnpm) version;
-
-  src = ./src;
-
-  pnpmDeps = testers.invalidateFetcherByDrvHash fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    inherit pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-+Vrv5ZiVIARDZrR5/4OYRmaecQQZmcZFtMjK4qhXKb8=";
-  };
-
-  nativeBuildInputs = [
-    makeShellWrapper
-    nodejs
-    pnpm
-    pnpmConfigHook
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 -t $out/lib/pnpm-11-test dist/index.js
-
-    makeWrapper ${lib.getExe nodejs} $out/bin/pnpm-11-test \
-      --add-flags "$out/lib/pnpm-11-test"
-
-    runHook postInstall
-  '';
-
-  __structuredAttrs = true;
-
-  meta = {
-    license = lib.licenses.mit;
-    mainProgram = "pnpm-11-test";
-    inherit (pnpm.meta) maintainers;
-  };
-})
diff --git a/pkgs/test/pnpm/pnpm_11/src/.gitignore b/pkgs/test/pnpm/pnpm_11/src/.gitignore
deleted file mode 100644
index 1eae0cf6700c..000000000000
--- a/pkgs/test/pnpm/pnpm_11/src/.gitignore
+++ /dev/null
@@ -1,2 +0,0 @@
-dist/
-node_modules/
diff --git a/pkgs/test/pnpm/pnpm_11/src/index.ts b/pkgs/test/pnpm/pnpm_11/src/index.ts
deleted file mode 100644
index accefceba62b..000000000000
--- a/pkgs/test/pnpm/pnpm_11/src/index.ts
+++ /dev/null
@@ -1 +0,0 @@
-console.log("Hello World");
diff --git a/pkgs/test/pnpm/pnpm_11/src/package.json b/pkgs/test/pnpm/pnpm_11/src/package.json
deleted file mode 100644
index 1eb3b51b3886..000000000000
--- a/pkgs/test/pnpm/pnpm_11/src/package.json
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  "name": "pnpm11test",
-  "version": "1.0.0",
-  "description": "",
-  "main": "dist/index.js",
-  "scripts": {
-    "build": "tsc",
-    "start": "node dist/index.js"
-  },
-  "license": "MIT",
-  "packageManager": "pnpm",
-  "type": "module",
-  "files": [
-    "dist/"
-  ],
-  "devDependencies": {
-    "@types/node": "^25.5.0",
-    "typescript": "^6.0.2"
-  }
-}
diff --git a/pkgs/test/pnpm/pnpm_11/src/pnpm-lock.yaml b/pkgs/test/pnpm/pnpm_11/src/pnpm-lock.yaml
deleted file mode 100644
index def71aa4e5a2..000000000000
--- a/pkgs/test/pnpm/pnpm_11/src/pnpm-lock.yaml
+++ /dev/null
@@ -1,39 +0,0 @@
-lockfileVersion: '9.0'
-
-settings:
-  autoInstallPeers: true
-  excludeLinksFromLockfile: false
-
-importers:
-
-  .:
-    devDependencies:
-      '@types/node':
-        specifier: ^25.5.0
-        version: 25.5.0
-      typescript:
-        specifier: ^6.0.2
-        version: 6.0.2
-
-packages:
-
-  '@types/node@25.5.0':
-    resolution: {integrity: sha512-jp2P3tQMSxWugkCUKLRPVUpGaL5MVFwF8RDuSRztfwgN1wmqJeMSbKlnEtQqU8UrhTmzEmZdu2I6v2dpp7XIxw==}
-
-  typescript@6.0.2:
-    resolution: {integrity: sha512-bGdAIrZ0wiGDo5l8c++HWtbaNCWTS4UTv7RaTH/ThVIgjkveJt83m74bBHMJkuCbslY8ixgLBVZJIOiQlQTjfQ==}
-    engines: {node: '>=14.17'}
-    hasBin: true
-
-  undici-types@7.18.2:
-    resolution: {integrity: sha512-AsuCzffGHJybSaRrmr5eHr81mwJU3kjw6M+uprWvCXiNeN9SOGwQ3Jn8jb8m3Z6izVgknn1R0FTCEAP2QrLY/w==}
-
-snapshots:
-
-  '@types/node@25.5.0':
-    dependencies:
-      undici-types: 7.18.2
-
-  typescript@6.0.2: {}
-
-  undici-types@7.18.2: {}
diff --git a/pkgs/test/pnpm/pnpm_11/src/tsconfig.json b/pkgs/test/pnpm/pnpm_11/src/tsconfig.json
deleted file mode 100644
index 3471bd329666..000000000000
--- a/pkgs/test/pnpm/pnpm_11/src/tsconfig.json
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  "compilerOptions": {
-    "target": "ESNext",
-    "module": "NodeNext",
-    "moduleResolution": "NodeNext",
-    "outDir": "dist",
-    "rootDir": ".",
-    "strict": true,
-    "esModuleInterop": true,
-    "skipLibCheck": true,
-    "forceConsistentCasingInFileNames": true
-  }
-}
diff --git a/pkgs/test/pnpm/pnpm_11_v3/default.nix b/pkgs/test/pnpm/pnpm_11_v3/default.nix
new file mode 100644
index 000000000000..fed05255ff0b
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm_11_v3/default.nix
@@ -0,0 +1,60 @@
+{
+  fetchPnpmDeps,
+  lib,
+  makeShellWrapper,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_11,
+  stdenv,
+  testers,
+}:
+let
+  pnpm = pnpm_11;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pnpm-test";
+  inherit (pnpm) version;
+
+  src = ./src;
+
+  pnpmDeps = testers.invalidateFetcherByDrvHash fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-+Vrv5ZiVIARDZrR5/4OYRmaecQQZmcZFtMjK4qhXKb8=";
+  };
+
+  nativeBuildInputs = [
+    makeShellWrapper
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/lib/pnpm-11-test dist/index.js
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/pnpm-11-test \
+      --add-flags "$out/lib/pnpm-11-test"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    license = lib.licenses.mit;
+    mainProgram = "pnpm-11-test";
+    inherit (pnpm.meta) maintainers;
+  };
+})
diff --git a/pkgs/test/pnpm/pnpm_11_v3/src/.gitignore b/pkgs/test/pnpm/pnpm_11_v3/src/.gitignore
new file mode 100644
index 000000000000..1eae0cf6700c
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm_11_v3/src/.gitignore
@@ -0,0 +1,2 @@
+dist/
+node_modules/
diff --git a/pkgs/test/pnpm/pnpm_11_v3/src/index.ts b/pkgs/test/pnpm/pnpm_11_v3/src/index.ts
new file mode 100644
index 000000000000..accefceba62b
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm_11_v3/src/index.ts
@@ -0,0 +1 @@
+console.log("Hello World");
diff --git a/pkgs/test/pnpm/pnpm_11_v3/src/package.json b/pkgs/test/pnpm/pnpm_11_v3/src/package.json
new file mode 100644
index 000000000000..1eb3b51b3886
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm_11_v3/src/package.json
@@ -0,0 +1,20 @@
+{
+  "name": "pnpm11test",
+  "version": "1.0.0",
+  "description": "",
+  "main": "dist/index.js",
+  "scripts": {
+    "build": "tsc",
+    "start": "node dist/index.js"
+  },
+  "license": "MIT",
+  "packageManager": "pnpm",
+  "type": "module",
+  "files": [
+    "dist/"
+  ],
+  "devDependencies": {
+    "@types/node": "^25.5.0",
+    "typescript": "^6.0.2"
+  }
+}
diff --git a/pkgs/test/pnpm/pnpm_11_v3/src/pnpm-lock.yaml b/pkgs/test/pnpm/pnpm_11_v3/src/pnpm-lock.yaml
new file mode 100644
index 000000000000..def71aa4e5a2
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm_11_v3/src/pnpm-lock.yaml
@@ -0,0 +1,39 @@
+lockfileVersion: '9.0'
+
+settings:
+  autoInstallPeers: true
+  excludeLinksFromLockfile: false
+
+importers:
+
+  .:
+    devDependencies:
+      '@types/node':
+        specifier: ^25.5.0
+        version: 25.5.0
+      typescript:
+        specifier: ^6.0.2
+        version: 6.0.2
+
+packages:
+
+  '@types/node@25.5.0':
+    resolution: {integrity: sha512-jp2P3tQMSxWugkCUKLRPVUpGaL5MVFwF8RDuSRztfwgN1wmqJeMSbKlnEtQqU8UrhTmzEmZdu2I6v2dpp7XIxw==}
+
+  typescript@6.0.2:
+    resolution: {integrity: sha512-bGdAIrZ0wiGDo5l8c++HWtbaNCWTS4UTv7RaTH/ThVIgjkveJt83m74bBHMJkuCbslY8ixgLBVZJIOiQlQTjfQ==}
+    engines: {node: '>=14.17'}
+    hasBin: true
+
+  undici-types@7.18.2:
+    resolution: {integrity: sha512-AsuCzffGHJybSaRrmr5eHr81mwJU3kjw6M+uprWvCXiNeN9SOGwQ3Jn8jb8m3Z6izVgknn1R0FTCEAP2QrLY/w==}
+
+snapshots:
+
+  '@types/node@25.5.0':
+    dependencies:
+      undici-types: 7.18.2
+
+  typescript@6.0.2: {}
+
+  undici-types@7.18.2: {}
diff --git a/pkgs/test/pnpm/pnpm_11_v3/src/tsconfig.json b/pkgs/test/pnpm/pnpm_11_v3/src/tsconfig.json
new file mode 100644
index 000000000000..3471bd329666
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm_11_v3/src/tsconfig.json
@@ -0,0 +1,13 @@
+{
+  "compilerOptions": {
+    "target": "ESNext",
+    "module": "NodeNext",
+    "moduleResolution": "NodeNext",
+    "outDir": "dist",
+    "rootDir": ".",
+    "strict": true,
+    "esModuleInterop": true,
+    "skipLibCheck": true,
+    "forceConsistentCasingInFileNames": true
+  }
+}
