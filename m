From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pnpm.tests.pnpm_*_v4: extend to check for platform specific packages
Date: Sat, 10 Oct 2026 09:43:57 +0000
Message-ID: <572432.patch.da9662826dd4@nixpkgs.nixlore.dev>
In-Reply-To: <572432@nixpkgs.nixlore.dev>
References: <572432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572432/commits/da9662826dd4be04c080890e5b50802833d2c853
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid regressions such as the one introduce in 12.7 (see parent
commit), add a few platform specific dependencies to our test to make
sure these are fetched on every platform no matter what.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 5e70f36b6ad677f95111af6cc26be82f540a161c)
Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/test/pnpm/default.nix                    | 17 ++++-
 pkgs/test/pnpm/integration/default.nix        | 59 +++++++++++++++
 pkgs/test/pnpm/integration/src/.gitignore     |  2 +
 pkgs/test/pnpm/integration/src/index.ts       |  1 +
 pkgs/test/pnpm/integration/src/package.json   | 25 +++++++
 pkgs/test/pnpm/integration/src/pnpm-lock.yaml | 74 +++++++++++++++++++
 pkgs/test/pnpm/integration/src/tsconfig.json  | 13 ++++
 pkgs/test/pnpm/pnpm_11_v4/default.nix         | 60 ---------------
 pkgs/test/pnpm/pnpm_11_v4/src/.gitignore      |  2 -
 pkgs/test/pnpm/pnpm_11_v4/src/index.ts        |  1 -
 pkgs/test/pnpm/pnpm_11_v4/src/package.json    | 20 -----
 pkgs/test/pnpm/pnpm_11_v4/src/pnpm-lock.yaml  | 39 ----------
 pkgs/test/pnpm/pnpm_11_v4/src/tsconfig.json   | 13 ----
 pkgs/test/pnpm/pnpm_12_v4/default.nix         | 60 ---------------
 pkgs/test/pnpm/pnpm_12_v4/src/.gitignore      |  2 -
 pkgs/test/pnpm/pnpm_12_v4/src/index.ts        |  1 -
 pkgs/test/pnpm/pnpm_12_v4/src/package.json    | 20 -----
 pkgs/test/pnpm/pnpm_12_v4/src/pnpm-lock.yaml  | 39 ----------
 pkgs/test/pnpm/pnpm_12_v4/src/tsconfig.json   | 13 ----
 19 files changed, 188 insertions(+), 273 deletions(-)
 create mode 100644 pkgs/test/pnpm/integration/default.nix
 create mode 100644 pkgs/test/pnpm/integration/src/.gitignore
 create mode 100644 pkgs/test/pnpm/integration/src/index.ts
 create mode 100644 pkgs/test/pnpm/integration/src/package.json
 create mode 100644 pkgs/test/pnpm/integration/src/pnpm-lock.yaml
 create mode 100644 pkgs/test/pnpm/integration/src/tsconfig.json
 delete mode 100644 pkgs/test/pnpm/pnpm_11_v4/default.nix
 delete mode 100644 pkgs/test/pnpm/pnpm_11_v4/src/.gitignore
 delete mode 100644 pkgs/test/pnpm/pnpm_11_v4/src/index.ts
 delete mode 100644 pkgs/test/pnpm/pnpm_11_v4/src/package.json
 delete mode 100644 pkgs/test/pnpm/pnpm_11_v4/src/pnpm-lock.yaml
 delete mode 100644 pkgs/test/pnpm/pnpm_11_v4/src/tsconfig.json
 delete mode 100644 pkgs/test/pnpm/pnpm_12_v4/default.nix
 delete mode 100644 pkgs/test/pnpm/pnpm_12_v4/src/.gitignore
 delete mode 100644 pkgs/test/pnpm/pnpm_12_v4/src/index.ts
 delete mode 100644 pkgs/test/pnpm/pnpm_12_v4/src/package.json
 delete mode 100644 pkgs/test/pnpm/pnpm_12_v4/src/pnpm-lock.yaml
 delete mode 100644 pkgs/test/pnpm/pnpm_12_v4/src/tsconfig.json

diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 0d552c7c86d2..37b02c04952c 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -1,9 +1,20 @@
-{ callPackage, lib }:
+{
+  callPackage,
+  lib,
+  pnpm_11,
+  pnpm_12,
+}:
 {
   pnpm-empty-lockfile = callPackage ./pnpm-empty-lockfile { };
   pnpm-fixup-state-db = callPackage ./pnpm-fixup-state-db { };
   pnpm-workspaces = lib.recurseIntoAttrs (callPackage ./pnpm-workspaces { });
   pnpm_11_v3 = callPackage ./pnpm_11_v3 { };
-  pnpm_11_v4 = callPackage ./pnpm_11_v4 { };
-  pnpm_12_v4 = callPackage ./pnpm_12_v4 { };
+  pnpm_11_v4 = callPackage ./integration/default.nix {
+    pnpm = pnpm_11;
+    pnpmDepsHash = "sha256-1u7zEw4tU9n3hYsVjiQPioGUHy9dN5yeQyidVyBvnQI=";
+  };
+  pnpm_12_v4 = callPackage ./integration/default.nix {
+    pnpm = pnpm_12;
+    pnpmDepsHash = "sha256-cj/RldHr60y9KwktAexAJI0hmp4HcIaBgbO1N2hkGVI=";
+  };
 }
diff --git a/pkgs/test/pnpm/integration/default.nix b/pkgs/test/pnpm/integration/default.nix
new file mode 100644
index 000000000000..06d0536aa5ec
--- /dev/null
+++ b/pkgs/test/pnpm/integration/default.nix
@@ -0,0 +1,59 @@
+{
+  fetchPnpmDeps,
+  lib,
+  makeShellWrapper,
+  nodejs-slim,
+  pnpmConfigHook,
+  stdenv,
+  testers,
+
+  pnpm,
+  pnpmDepsHash,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixpkgs-pnpm-integration-test";
+  inherit (pnpm) version;
+
+  src = ./src;
+
+  pnpmDeps = testers.invalidateFetcherByDrvHash fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = pnpmDepsHash;
+  };
+
+  nativeBuildInputs = [
+    makeShellWrapper
+    nodejs-slim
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
+    install -Dm644 -t $out/lib/nixpkgs-pnpm-integration-test dist/index.js
+
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/nixpkgs-pnpm-integration-test \
+      --add-flags "$out/lib/nixpkgs-pnpm-integration-test"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    license = lib.licenses.mit;
+    mainProgram = "nixpkgs-pnpm-integration-test";
+    inherit (pnpm.meta) maintainers;
+  };
+})
diff --git a/pkgs/test/pnpm/integration/src/.gitignore b/pkgs/test/pnpm/integration/src/.gitignore
new file mode 100644
index 000000000000..1eae0cf6700c
--- /dev/null
+++ b/pkgs/test/pnpm/integration/src/.gitignore
@@ -0,0 +1,2 @@
+dist/
+node_modules/
diff --git a/pkgs/test/pnpm/integration/src/index.ts b/pkgs/test/pnpm/integration/src/index.ts
new file mode 100644
index 000000000000..accefceba62b
--- /dev/null
+++ b/pkgs/test/pnpm/integration/src/index.ts
@@ -0,0 +1 @@
+console.log("Hello World");
diff --git a/pkgs/test/pnpm/integration/src/package.json b/pkgs/test/pnpm/integration/src/package.json
new file mode 100644
index 000000000000..bdb2755231e4
--- /dev/null
+++ b/pkgs/test/pnpm/integration/src/package.json
@@ -0,0 +1,25 @@
+{
+  "name": "pnpm-nixpkgs-integration-test",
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
+  },
+  "optionalDependencies": {
+    "@unrs/resolver-binding-darwin-x64": "^1.12.2",
+    "@unrs/resolver-binding-linux-x64-gnu": "^1.12.2",
+    "@unrs/resolver-binding-win32-arm64-msvc": "^1.12.2"
+  }
+}
diff --git a/pkgs/test/pnpm/integration/src/pnpm-lock.yaml b/pkgs/test/pnpm/integration/src/pnpm-lock.yaml
new file mode 100644
index 000000000000..56f820d1e6c7
--- /dev/null
+++ b/pkgs/test/pnpm/integration/src/pnpm-lock.yaml
@@ -0,0 +1,74 @@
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
+        version: 25.9.6
+      typescript:
+        specifier: ^6.0.2
+        version: 6.0.3
+    optionalDependencies:
+      '@unrs/resolver-binding-darwin-x64':
+        specifier: ^1.12.2
+        version: 1.12.2
+      '@unrs/resolver-binding-linux-x64-gnu':
+        specifier: ^1.12.2
+        version: 1.12.2
+      '@unrs/resolver-binding-win32-arm64-msvc':
+        specifier: ^1.12.2
+        version: 1.12.2
+
+packages:
+
+  '@types/node@25.9.6':
+    resolution: {integrity: sha512-JR6Q/PV5DKFvjrGFVqQJdeG0qvsqQQLDa3TzFrqVwhqRXqwNaxPo2KYCtCQXpOdIulCouKwT7a6in9nFthBAzw==}
+
+  '@unrs/resolver-binding-darwin-x64@1.12.2':
+    resolution: {integrity: sha512-f7rPLi/T1HVKZu/u6t87lroib16n8vrSzcyxI7lg4BGO9UF26KhQL44sd9eOUgrTYhvRXtWOIZT5PejdPyJfUA==}
+    cpu: [x64]
+    os: [darwin]
+
+  '@unrs/resolver-binding-linux-x64-gnu@1.12.2':
+    resolution: {integrity: sha512-mPsUhunKKDih5O96Y6enDQyHc1SqBPlY1E/SfMWDM3EdJ95Z9CArPeCVwCCqbP45ljvivdEk8Fxn+SIb1rDAJQ==}
+    cpu: [x64]
+    os: [linux]
+    libc: [glibc]
+
+  '@unrs/resolver-binding-win32-arm64-msvc@1.12.2':
+    resolution: {integrity: sha512-qzNyg3xL0VPQmCaUh+N5jSitce6k+uCBfMDesWRnlULOZaqUkaJ0ybdT+UqlAWJoQjuqfIU/0Ptx9bteN4D82g==}
+    cpu: [arm64]
+    os: [win32]
+
+  typescript@6.0.3:
+    resolution: {integrity: sha512-y2TvuxSZPDyQakkFRPZHKFm+KKVqIisdg9/CZwm9ftvKXLP8NRWj38/ODjNbr43SsoXqNuAisEf1GdCxqWcdBw==}
+    engines: {node: '>=14.17'}
+    hasBin: true
+
+  undici-types@7.24.6:
+    resolution: {integrity: sha512-WRNW+sJgj5OBN4/0JpHFqtqzhpbnV0GuB+OozA9gCL7a993SmU+1JBZCzLNxYsbMfIeDL+lTsphD5jN5N+n0zg==}
+
+snapshots:
+
+  '@types/node@25.9.6':
+    dependencies:
+      undici-types: 7.24.6
+
+  '@unrs/resolver-binding-darwin-x64@1.12.2':
+    optional: true
+
+  '@unrs/resolver-binding-linux-x64-gnu@1.12.2':
+    optional: true
+
+  '@unrs/resolver-binding-win32-arm64-msvc@1.12.2':
+    optional: true
+
+  typescript@6.0.3: {}
+
+  undici-types@7.24.6: {}
diff --git a/pkgs/test/pnpm/integration/src/tsconfig.json b/pkgs/test/pnpm/integration/src/tsconfig.json
new file mode 100644
index 000000000000..3471bd329666
--- /dev/null
+++ b/pkgs/test/pnpm/integration/src/tsconfig.json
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
diff --git a/pkgs/test/pnpm/pnpm_11_v4/default.nix b/pkgs/test/pnpm/pnpm_11_v4/default.nix
deleted file mode 100644
index 91c8173c1b8d..000000000000
--- a/pkgs/test/pnpm/pnpm_11_v4/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  fetchPnpmDeps,
-  lib,
-  makeShellWrapper,
-  nodejs-slim,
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
-    fetcherVersion = 4;
-    hash = "sha256-f5EC0m+y9vvt+6alquFjdgGmH8ha1YprthBU3dnq9SE=";
-  };
-
-  nativeBuildInputs = [
-    makeShellWrapper
-    nodejs-slim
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
-    makeWrapper ${lib.getExe nodejs-slim} $out/bin/pnpm-11-test \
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
diff --git a/pkgs/test/pnpm/pnpm_11_v4/src/.gitignore b/pkgs/test/pnpm/pnpm_11_v4/src/.gitignore
deleted file mode 100644
index 1eae0cf6700c..000000000000
--- a/pkgs/test/pnpm/pnpm_11_v4/src/.gitignore
+++ /dev/null
@@ -1,2 +0,0 @@
-dist/
-node_modules/
diff --git a/pkgs/test/pnpm/pnpm_11_v4/src/index.ts b/pkgs/test/pnpm/pnpm_11_v4/src/index.ts
deleted file mode 100644
index accefceba62b..000000000000
--- a/pkgs/test/pnpm/pnpm_11_v4/src/index.ts
+++ /dev/null
@@ -1 +0,0 @@
-console.log("Hello World");
diff --git a/pkgs/test/pnpm/pnpm_11_v4/src/package.json b/pkgs/test/pnpm/pnpm_11_v4/src/package.json
deleted file mode 100644
index 1eb3b51b3886..000000000000
--- a/pkgs/test/pnpm/pnpm_11_v4/src/package.json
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
diff --git a/pkgs/test/pnpm/pnpm_11_v4/src/pnpm-lock.yaml b/pkgs/test/pnpm/pnpm_11_v4/src/pnpm-lock.yaml
deleted file mode 100644
index def71aa4e5a2..000000000000
--- a/pkgs/test/pnpm/pnpm_11_v4/src/pnpm-lock.yaml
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
diff --git a/pkgs/test/pnpm/pnpm_11_v4/src/tsconfig.json b/pkgs/test/pnpm/pnpm_11_v4/src/tsconfig.json
deleted file mode 100644
index 3471bd329666..000000000000
--- a/pkgs/test/pnpm/pnpm_11_v4/src/tsconfig.json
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
diff --git a/pkgs/test/pnpm/pnpm_12_v4/default.nix b/pkgs/test/pnpm/pnpm_12_v4/default.nix
deleted file mode 100644
index 0106a8054cc1..000000000000
--- a/pkgs/test/pnpm/pnpm_12_v4/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  fetchPnpmDeps,
-  lib,
-  makeShellWrapper,
-  nodejs-slim,
-  pnpmConfigHook,
-  pnpm_12,
-  stdenv,
-  testers,
-}:
-let
-  pnpm = pnpm_12;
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
-    fetcherVersion = 4;
-    hash = "sha256-NDGKyqZasK13YkmNQ1ypP14rCP8wp2llT8bnKUi4/zo=";
-  };
-
-  nativeBuildInputs = [
-    makeShellWrapper
-    nodejs-slim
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
-    install -Dm644 -t $out/lib/pnpm-12-test dist/index.js
-
-    makeWrapper ${lib.getExe nodejs-slim} $out/bin/pnpm-12-test \
-      --add-flags "$out/lib/pnpm-12-test"
-
-    runHook postInstall
-  '';
-
-  __structuredAttrs = true;
-
-  meta = {
-    license = lib.licenses.mit;
-    mainProgram = "pnpm-12-test";
-    inherit (pnpm.meta) maintainers;
-  };
-})
diff --git a/pkgs/test/pnpm/pnpm_12_v4/src/.gitignore b/pkgs/test/pnpm/pnpm_12_v4/src/.gitignore
deleted file mode 100644
index 1eae0cf6700c..000000000000
--- a/pkgs/test/pnpm/pnpm_12_v4/src/.gitignore
+++ /dev/null
@@ -1,2 +0,0 @@
-dist/
-node_modules/
diff --git a/pkgs/test/pnpm/pnpm_12_v4/src/index.ts b/pkgs/test/pnpm/pnpm_12_v4/src/index.ts
deleted file mode 100644
index accefceba62b..000000000000
--- a/pkgs/test/pnpm/pnpm_12_v4/src/index.ts
+++ /dev/null
@@ -1 +0,0 @@
-console.log("Hello World");
diff --git a/pkgs/test/pnpm/pnpm_12_v4/src/package.json b/pkgs/test/pnpm/pnpm_12_v4/src/package.json
deleted file mode 100644
index db1ebc211925..000000000000
--- a/pkgs/test/pnpm/pnpm_12_v4/src/package.json
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  "name": "pnpm12test",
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
diff --git a/pkgs/test/pnpm/pnpm_12_v4/src/pnpm-lock.yaml b/pkgs/test/pnpm/pnpm_12_v4/src/pnpm-lock.yaml
deleted file mode 100644
index 9443db3a4077..000000000000
--- a/pkgs/test/pnpm/pnpm_12_v4/src/pnpm-lock.yaml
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
-        version: 25.9.6
-      typescript:
-        specifier: ^6.0.2
-        version: 6.0.3
-
-packages:
-
-  '@types/node@25.9.6':
-    resolution: {integrity: sha512-JR6Q/PV5DKFvjrGFVqQJdeG0qvsqQQLDa3TzFrqVwhqRXqwNaxPo2KYCtCQXpOdIulCouKwT7a6in9nFthBAzw==}
-
-  typescript@6.0.3:
-    resolution: {integrity: sha512-y2TvuxSZPDyQakkFRPZHKFm+KKVqIisdg9/CZwm9ftvKXLP8NRWj38/ODjNbr43SsoXqNuAisEf1GdCxqWcdBw==}
-    engines: {node: '>=14.17'}
-    hasBin: true
-
-  undici-types@7.24.6:
-    resolution: {integrity: sha512-WRNW+sJgj5OBN4/0JpHFqtqzhpbnV0GuB+OozA9gCL7a993SmU+1JBZCzLNxYsbMfIeDL+lTsphD5jN5N+n0zg==}
-
-snapshots:
-
-  '@types/node@25.9.6':
-    dependencies:
-      undici-types: 7.24.6
-
-  typescript@6.0.3: {}
-
-  undici-types@7.24.6: {}
diff --git a/pkgs/test/pnpm/pnpm_12_v4/src/tsconfig.json b/pkgs/test/pnpm/pnpm_12_v4/src/tsconfig.json
deleted file mode 100644
index 3471bd329666..000000000000
--- a/pkgs/test/pnpm/pnpm_12_v4/src/tsconfig.json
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
