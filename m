From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pnpm-fixup-state-db: init at 1.0.0
Date: Mon, 30 Mar 2026 20:58:10 +0000
Message-ID: <505103.patch.921251820708@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103/commits/921251820708a876752a4aa1f1f3e7b808e61ac2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/fetch-pnpm-deps/default.nix          |  14 ++
 .../pn/pnpm-fixup-state-db/package.nix        |  34 +++
 .../pn/pnpm-fixup-state-db/src/.gitignore     |   2 +
 .../pn/pnpm-fixup-state-db/src/index.ts       |  61 ++++++
 .../pnpm-fixup-state-db/src/package-lock.json | 200 ++++++++++++++++++
 .../pn/pnpm-fixup-state-db/src/package.json   |  19 ++
 .../pn/pnpm-fixup-state-db/src/tsconfig.json  |  10 +
 pkgs/development/tools/pnpm/generic.nix       |   2 +-
 pkgs/test/pnpm/default.nix                    |   1 +
 .../test/pnpm/pnpm-fixup-state-db/default.nix |  23 ++
 pkgs/test/pnpm/pnpm-fixup-state-db/index.db   | Bin 0 -> 65536 bytes
 11 files changed, 365 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
 create mode 100644 pkgs/by-name/pn/pnpm-fixup-state-db/src/.gitignore
 create mode 100644 pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
 create mode 100644 pkgs/by-name/pn/pnpm-fixup-state-db/src/package-lock.json
 create mode 100644 pkgs/by-name/pn/pnpm-fixup-state-db/src/package.json
 create mode 100644 pkgs/by-name/pn/pnpm-fixup-state-db/src/tsconfig.json
 create mode 100644 pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
 create mode 100644 pkgs/test/pnpm/pnpm-fixup-state-db/index.db

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 6b33c263b895..80b637b57ddf 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -7,6 +7,7 @@
   cacert,
   makeSetupHook,
   pnpm,
+  pnpm-fixup-state-db,
   writableTmpDirAsHomeHook,
   yq,
   zstd,
@@ -47,6 +48,14 @@ in
           };
 
       filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
+
+      pnpm-fixup-state-db' =
+        if pnpm.nodejs or null != null then
+          pnpm-fixup-state-db.override {
+            inherit (pnpm) nodejs;
+          }
+        else
+          pnpm-fixup-state-db;
     in
     # pnpmWorkspace was deprecated, so throw if it's used.
     assert (lib.throwIf (args ? pnpmWorkspace)
@@ -77,6 +86,7 @@ in
               jq
               moreutils
               pnpm # from args
+              pnpm-fixup-state-db'
               yq
               zstd
             ]
@@ -146,6 +156,10 @@ in
                 jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
               done
 
+              if [ -f "$storePath/v11/index.db" ]; then
+                pnpm-fixup-state-db "$storePath/v11";
+              fi
+
               # This folder contains symlinks to /build/source which we don't need
               # since https://github.com/pnpm/pnpm/releases/tag/v10.27.0
               rm -rf $storePath/{v3,v10}/projects
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix b/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
new file mode 100644
index 000000000000..66c5da928e16
--- /dev/null
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
@@ -0,0 +1,34 @@
+{
+  buildNpmPackage,
+  lib,
+  nodejs,
+  pnpm,
+  tests,
+}:
+buildNpmPackage {
+  pname = "pnpm-fixup-state-db";
+  version = "1.0.0";
+
+  src = ./src;
+
+  inherit nodejs;
+
+  npmDepsHash = "sha256-um6a4pEtPtdxHBRq9g5ZW20wIQAMjWJ3qF96XuxJg8o=";
+
+  postInstall = ''
+    makeWrapper ${lib.getExe nodejs} $out/bin/pnpm-fixup-state-db \
+      --add-flags "$out/lib/node_modules/pnpm-fixup-state-db"
+  '';
+
+  passthru.tests = {
+    inherit (tests) pnpm;
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    license = lib.licenses.mit;
+    mainProgram = "pnpm-fixup-state-db";
+    inherit (pnpm.meta) maintainers;
+  };
+}
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/.gitignore b/pkgs/by-name/pn/pnpm-fixup-state-db/src/.gitignore
new file mode 100644
index 000000000000..23a608b6addd
--- /dev/null
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/.gitignore
@@ -0,0 +1,2 @@
+node_modules
+*.js
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
new file mode 100644
index 000000000000..648af50f3545
--- /dev/null
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts
@@ -0,0 +1,61 @@
+#!/usr/bin/env node
+import { packForStorage, StoreIndex } from '@pnpm/store.index';
+
+interface FileMetadata {
+    checkedAt: number;
+}
+
+interface Metadata {
+    files: Map<string, FileMetadata>;
+}
+
+function validateMetadata(data: unknown): data is Metadata {
+    return (data as Metadata).files instanceof Map;
+}
+
+// from https://github.com/pnpm/pnpm/blob/52ee08aad4fcc0dfb92bc35cc5aaf3d07f8f3246/worker/src/start.ts#L235
+function packToShared (data: unknown): Uint8Array {
+  const packed = packForStorage(data)
+  const shared = new SharedArrayBuffer(packed.byteLength)
+  const view = new Uint8Array(shared)
+  view.set(packed)
+  return view
+}
+
+const main = () => {
+  const storePath = process.argv[2];
+  const index = new StoreIndex(storePath);
+
+  const newEntries = [] as Parameters<StoreIndex["setRawMany"]>[0]
+
+  for (const [key, data] of index.entries()) {
+    console.debug(`Mapping ${key}...`);
+    if (!validateMetadata(data)) {
+        console.debug(`Data of ${key}:`, data);
+        throw new Error(`Failed to read data for ${key}`);
+    }
+    const newFiles = new Map<string, FileMetadata>();
+    for (const [path, metadata] of data.files.entries()) {
+        newFiles.set(path, {
+            ...metadata,
+            checkedAt: 0,
+        });
+    }
+    newEntries.push({
+        key,
+        buffer: packToShared({
+            ...data,
+            files: newFiles,
+        } as Metadata)
+    });
+  }
+
+  // As pnpm is highly parallelized, the order of the data in the database is random. Therefore, we need to sort our changed data and replace all data in the database
+  const sortedEntries = newEntries.sort((a, b) => a.key > b.key ? 1 : -1);
+
+  // Delete all entries and add them in a deterministic order
+  index.deleteMany(sortedEntries.map(m => m.key));
+  index.setRawMany(sortedEntries);
+};
+
+main();
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/package-lock.json b/pkgs/by-name/pn/pnpm-fixup-state-db/src/package-lock.json
new file mode 100644
index 000000000000..0e0a14c8b47c
--- /dev/null
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/package-lock.json
@@ -0,0 +1,200 @@
+{
+  "name": "pnpm-fixup-state-db",
+  "version": "0.0.0",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "name": "pnpm-fixup-state-db",
+      "version": "0.0.0",
+      "license": "MIT",
+      "dependencies": {
+        "@pnpm/store.index": "^1100.0.0"
+      },
+      "devDependencies": {
+        "@types/node": "^25.6.0",
+        "typescript": "^6.0.3"
+      }
+    },
+    "node_modules/@msgpackr-extract/msgpackr-extract-darwin-arm64": {
+      "version": "3.0.3",
+      "resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-darwin-arm64/-/msgpackr-extract-darwin-arm64-3.0.3.tgz",
+      "integrity": "sha512-QZHtlVgbAdy2zAqNA9Gu1UpIuI8Xvsd1v8ic6B2pZmeFnFcMWiPLfWXh7TVw4eGEZ/C9TH281KwhVoeQUKbyjw==",
+      "cpu": [
+        "arm64"
+      ],
+      "license": "MIT",
+      "optional": true,
+      "os": [
+        "darwin"
+      ]
+    },
+    "node_modules/@msgpackr-extract/msgpackr-extract-darwin-x64": {
+      "version": "3.0.3",
+      "resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-darwin-x64/-/msgpackr-extract-darwin-x64-3.0.3.tgz",
+      "integrity": "sha512-mdzd3AVzYKuUmiWOQ8GNhl64/IoFGol569zNRdkLReh6LRLHOXxU4U8eq0JwaD8iFHdVGqSy4IjFL4reoWCDFw==",
+      "cpu": [
+        "x64"
+      ],
+      "license": "MIT",
+      "optional": true,
+      "os": [
+        "darwin"
+      ]
+    },
+    "node_modules/@msgpackr-extract/msgpackr-extract-linux-arm": {
+      "version": "3.0.3",
+      "resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-arm/-/msgpackr-extract-linux-arm-3.0.3.tgz",
+      "integrity": "sha512-fg0uy/dG/nZEXfYilKoRe7yALaNmHoYeIoJuJ7KJ+YyU2bvY8vPv27f7UKhGRpY6euFYqEVhxCFZgAUNQBM3nw==",
+      "cpu": [
+        "arm"
+      ],
+      "license": "MIT",
+      "optional": true,
+      "os": [
+        "linux"
+      ]
+    },
+    "node_modules/@msgpackr-extract/msgpackr-extract-linux-arm64": {
+      "version": "3.0.3",
+      "resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-arm64/-/msgpackr-extract-linux-arm64-3.0.3.tgz",
+      "integrity": "sha512-YxQL+ax0XqBJDZiKimS2XQaf+2wDGVa1enVRGzEvLLVFeqa5kx2bWbtcSXgsxjQB7nRqqIGFIcLteF/sHeVtQg==",
+      "cpu": [
+        "arm64"
+      ],
+      "license": "MIT",
+      "optional": true,
+      "os": [
+        "linux"
+      ]
+    },
+    "node_modules/@msgpackr-extract/msgpackr-extract-linux-x64": {
+      "version": "3.0.3",
+      "resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-x64/-/msgpackr-extract-linux-x64-3.0.3.tgz",
+      "integrity": "sha512-cvwNfbP07pKUfq1uH+S6KJ7dT9K8WOE4ZiAcsrSes+UY55E/0jLYc+vq+DO7jlmqRb5zAggExKm0H7O/CBaesg==",
+      "cpu": [
+        "x64"
+      ],
+      "license": "MIT",
+      "optional": true,
+      "os": [
+        "linux"
+      ]
+    },
+    "node_modules/@msgpackr-extract/msgpackr-extract-win32-x64": {
+      "version": "3.0.3",
+      "resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-win32-x64/-/msgpackr-extract-win32-x64-3.0.3.tgz",
+      "integrity": "sha512-x0fWaQtYp4E6sktbsdAqnehxDgEc/VwM7uLsRCYWaiGu0ykYdZPiS8zCWdnjHwyiumousxfBm4SO31eXqwEZhQ==",
+      "cpu": [
+        "x64"
+      ],
+      "license": "MIT",
+      "optional": true,
+      "os": [
+        "win32"
+      ]
+    },
+    "node_modules/@pnpm/store.index": {
+      "version": "1100.0.0",
+      "resolved": "https://registry.npmjs.org/@pnpm/store.index/-/store.index-1100.0.0.tgz",
+      "integrity": "sha512-eVd5DHiD6hyr2hrkIlh3z07SOiVqoGvFnPAb+rL6piXd9889trSyUjDXBlkJj7gyipAQoo8xMHHixoPp/sHnFA==",
+      "license": "MIT",
+      "dependencies": {
+        "msgpackr": "1.11.8"
+      },
+      "engines": {
+        "node": ">=22.13"
+      },
+      "funding": {
+        "url": "https://opencollective.com/pnpm"
+      }
+    },
+    "node_modules/@types/node": {
+      "version": "25.6.0",
+      "resolved": "https://registry.npmjs.org/@types/node/-/node-25.6.0.tgz",
+      "integrity": "sha512-+qIYRKdNYJwY3vRCZMdJbPLJAtGjQBudzZzdzwQYkEPQd+PJGixUL5QfvCLDaULoLv+RhT3LDkwEfKaAkgSmNQ==",
+      "dev": true,
+      "license": "MIT",
+      "dependencies": {
+        "undici-types": "~7.19.0"
+      }
+    },
+    "node_modules/detect-libc": {
+      "version": "2.1.2",
+      "resolved": "https://registry.npmjs.org/detect-libc/-/detect-libc-2.1.2.tgz",
+      "integrity": "sha512-Btj2BOOO83o3WyH59e8MgXsxEQVcarkUOpEYrubB0urwnN10yQ364rsiByU11nZlqWYZm05i/of7io4mzihBtQ==",
+      "license": "Apache-2.0",
+      "optional": true,
+      "engines": {
+        "node": ">=8"
+      }
+    },
+    "node_modules/msgpackr": {
+      "version": "1.11.8",
+      "resolved": "https://registry.npmjs.org/msgpackr/-/msgpackr-1.11.8.tgz",
+      "integrity": "sha512-bC4UGzHhVvgDNS7kn9tV8fAucIYUBuGojcaLiz7v+P63Lmtm0Xeji8B/8tYKddALXxJLpwIeBmUN3u64C4YkRA==",
+      "license": "MIT",
+      "optionalDependencies": {
+        "msgpackr-extract": "^3.0.2"
+      }
+    },
+    "node_modules/msgpackr-extract": {
+      "version": "3.0.3",
+      "resolved": "https://registry.npmjs.org/msgpackr-extract/-/msgpackr-extract-3.0.3.tgz",
+      "integrity": "sha512-P0efT1C9jIdVRefqjzOQ9Xml57zpOXnIuS+csaB4MdZbTdmGDLo8XhzBG1N7aO11gKDDkJvBLULeFTo46wwreA==",
+      "hasInstallScript": true,
+      "license": "MIT",
+      "optional": true,
+      "dependencies": {
+        "node-gyp-build-optional-packages": "5.2.2"
+      },
+      "bin": {
+        "download-msgpackr-prebuilds": "bin/download-prebuilds.js"
+      },
+      "optionalDependencies": {
+        "@msgpackr-extract/msgpackr-extract-darwin-arm64": "3.0.3",
+        "@msgpackr-extract/msgpackr-extract-darwin-x64": "3.0.3",
+        "@msgpackr-extract/msgpackr-extract-linux-arm": "3.0.3",
+        "@msgpackr-extract/msgpackr-extract-linux-arm64": "3.0.3",
+        "@msgpackr-extract/msgpackr-extract-linux-x64": "3.0.3",
+        "@msgpackr-extract/msgpackr-extract-win32-x64": "3.0.3"
+      }
+    },
+    "node_modules/node-gyp-build-optional-packages": {
+      "version": "5.2.2",
+      "resolved": "https://registry.npmjs.org/node-gyp-build-optional-packages/-/node-gyp-build-optional-packages-5.2.2.tgz",
+      "integrity": "sha512-s+w+rBWnpTMwSFbaE0UXsRlg7hU4FjekKU4eyAih5T8nJuNZT1nNsskXpxmeqSK9UzkBl6UgRlnKc8hz8IEqOw==",
+      "license": "MIT",
+      "optional": true,
+      "dependencies": {
+        "detect-libc": "^2.0.1"
+      },
+      "bin": {
+        "node-gyp-build-optional-packages": "bin.js",
+        "node-gyp-build-optional-packages-optional": "optional.js",
+        "node-gyp-build-optional-packages-test": "build-test.js"
+      }
+    },
+    "node_modules/typescript": {
+      "version": "6.0.3",
+      "resolved": "https://registry.npmjs.org/typescript/-/typescript-6.0.3.tgz",
+      "integrity": "sha512-y2TvuxSZPDyQakkFRPZHKFm+KKVqIisdg9/CZwm9ftvKXLP8NRWj38/ODjNbr43SsoXqNuAisEf1GdCxqWcdBw==",
+      "dev": true,
+      "license": "Apache-2.0",
+      "bin": {
+        "tsc": "bin/tsc",
+        "tsserver": "bin/tsserver"
+      },
+      "engines": {
+        "node": ">=14.17"
+      }
+    },
+    "node_modules/undici-types": {
+      "version": "7.19.2",
+      "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.19.2.tgz",
+      "integrity": "sha512-qYVnV5OEm2AW8cJMCpdV20CDyaN3g0AjDlOGf1OW4iaDEx8MwdtChUp4zu4H0VP3nDRF/8RKWH+IPp9uW0YGZg==",
+      "dev": true,
+      "license": "MIT"
+    }
+  }
+}
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/package.json b/pkgs/by-name/pn/pnpm-fixup-state-db/src/package.json
new file mode 100644
index 000000000000..17da52cd5e9e
--- /dev/null
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/package.json
@@ -0,0 +1,19 @@
+{
+  "name": "pnpm-fixup-state-db",
+  "version": "0.0.0",
+  "description": "Fixup pnpm v11-store index.db to remove impurities",
+  "license": "MIT",
+  "author": "Sefa Eyeoglu <contact@scrumplex.net>",
+  "type": "module",
+  "main": "index.js",
+  "dependencies": {
+    "@pnpm/store.index": "^1100.0.0"
+  },
+  "devDependencies": {
+    "@types/node": "^25.6.0",
+    "typescript": "^6.0.3"
+  },
+  "scripts": {
+    "build": "tsc"
+  }
+}
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/tsconfig.json b/pkgs/by-name/pn/pnpm-fixup-state-db/src/tsconfig.json
new file mode 100644
index 000000000000..55cc552808e3
--- /dev/null
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/src/tsconfig.json
@@ -0,0 +1,10 @@
+{
+  "compilerOptions": {
+    "module": "nodenext",
+    "target": "esnext",
+    "lib": ["esnext"],
+    "types": ["node"],
+    "strict": true
+  },
+  "include": ["index.ts"]
+}
diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 82253bf52d46..76a0b40835e4 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -103,7 +103,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
               ];
             })
           );
-      inherit majorVersion;
+      inherit nodejs majorVersion;
 
       tests.version = lib.optionalAttrs withNode (
         testers.testVersion { package = finalAttrs.finalPackage; }
diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 1e7d882ce295..85874ec1a57f 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -1,4 +1,5 @@
 { callPackage }:
 {
   pnpm-empty-lockfile = callPackage ./pnpm-empty-lockfile { };
+  pnpm-fixup-state-db = callPackage ./pnpm-fixup-state-db { };
 }
diff --git a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
new file mode 100644
index 000000000000..f4c47ae00efa
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
@@ -0,0 +1,23 @@
+{
+  pnpm-fixup-state-db,
+  testers,
+  sqlite,
+}:
+testers.runCommand {
+  name = "pnpm-fixup-state-db-test";
+
+  nativeBuildInputs = [
+    pnpm-fixup-state-db
+    sqlite
+  ];
+
+  script = ''
+    install -Dm644 ${./index.db} ./store/index.db
+
+    pnpm-fixup-state-db ./store
+
+    cp ./store/index.db $out
+  '';
+
+  hash = "sha256-tjpKgdMvDcs0X65PENIsiHELYPzVupEH3jS4PyLsF40=";
+}
diff --git a/pkgs/test/pnpm/pnpm-fixup-state-db/index.db b/pkgs/test/pnpm/pnpm-fixup-state-db/index.db
new file mode 100644
index 0000000000000000000000000000000000000000..705910416a042a68be532125cea69f6f6ee943dc
GIT binary patch
literal 65536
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
BWXJ#j

literal 0
HcmV?d00001

