From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] github-script: add TypeScript configuration
Date: Tue, 11 Nov 2025 10:12:15 +0000
Message-ID: <460627.patch.443bdb503eb5@nixpkgs.nixlore.dev>
In-Reply-To: <460627@nixpkgs.nixlore.dev>
References: <460627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460627/commits/443bdb503eb52b4284f21b2b234f1dbff3f2d252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add tsconfig.json with checkJs enabled to type-check JavaScript files
using JSDoc annotations. Add TypeScript and @types/node as dev
dependencies to enable type checking.
---
 ci/github-script/package-lock.json | 32 ++++++++++++++++++++++++++----
 ci/github-script/package.json      |  4 ++++
 ci/github-script/tsconfig.json     | 24 ++++++++++++++++++++++
 3 files changed, 56 insertions(+), 4 deletions(-)
 create mode 100644 ci/github-script/tsconfig.json

diff --git a/ci/github-script/package-lock.json b/ci/github-script/package-lock.json
index 0dcc9b68e259..2cebb5ddabb9 100644
--- a/ci/github-script/package-lock.json
+++ b/ci/github-script/package-lock.json
@@ -10,6 +10,10 @@
         "@actions/github": "6.0.1",
         "bottleneck": "2.19.5",
         "commander": "14.0.0"
+      },
+      "devDependencies": {
+        "@types/node": "14.18.63",
+        "typescript": "5.9.3"
       }
     },
     "node_modules/@actions/artifact": {
@@ -671,6 +675,19 @@
         "protoc-gen-ts": "bin/protoc-gen-ts"
       }
     },
+    "node_modules/@protobuf-ts/plugin/node_modules/typescript": {
+      "version": "3.9.10",
+      "resolved": "https://registry.npmjs.org/typescript/-/typescript-3.9.10.tgz",
+      "integrity": "sha512-w6fIxVE/H1PkLKcCPsFqKE7Kv7QUwhU8qQY2MueZXWx5cPZdwFupLgKK3vntcK98BtNHZtAF4LA/yl2a7k8R6Q==",
+      "license": "Apache-2.0",
+      "bin": {
+        "tsc": "bin/tsc",
+        "tsserver": "bin/tsserver"
+      },
+      "engines": {
+        "node": ">=4.2.0"
+      }
+    },
     "node_modules/@protobuf-ts/protoc": {
       "version": "2.11.1",
       "resolved": "https://registry.npmjs.org/@protobuf-ts/protoc/-/protoc-2.11.1.tgz",
@@ -695,6 +712,13 @@
         "@protobuf-ts/runtime": "^2.11.1"
       }
     },
+    "node_modules/@types/node": {
+      "version": "14.18.63",
+      "resolved": "https://registry.npmjs.org/@types/node/-/node-14.18.63.tgz",
+      "integrity": "sha512-fAtCfv4jJg+ExtXhvCkCqUKZ+4ok/JQk01qDKhL5BDDoS3AxKXhV5/MAVUZyQnSEd2GT92fkgZl0pz0Q0AzcIQ==",
+      "dev": true,
+      "license": "MIT"
+    },
     "node_modules/@typescript/vfs": {
       "version": "1.6.1",
       "resolved": "https://registry.npmjs.org/@typescript/vfs/-/vfs-1.6.1.tgz",
@@ -1716,16 +1740,16 @@
       }
     },
     "node_modules/typescript": {
-      "version": "3.9.10",
-      "resolved": "https://registry.npmjs.org/typescript/-/typescript-3.9.10.tgz",
-      "integrity": "sha512-w6fIxVE/H1PkLKcCPsFqKE7Kv7QUwhU8qQY2MueZXWx5cPZdwFupLgKK3vntcK98BtNHZtAF4LA/yl2a7k8R6Q==",
+      "version": "5.9.3",
+      "resolved": "https://registry.npmjs.org/typescript/-/typescript-5.9.3.tgz",
+      "integrity": "sha512-jl1vZzPDinLr9eUt3J/t7V6FgNEw9QjvBPdysz9KfQDD41fQrC2Y4vKQdiaUpFT4bXlb1RHhLpp8wtm6M5TgSw==",
       "license": "Apache-2.0",
       "bin": {
         "tsc": "bin/tsc",
         "tsserver": "bin/tsserver"
       },
       "engines": {
-        "node": ">=4.2.0"
+        "node": ">=14.17"
       }
     },
     "node_modules/undici": {
diff --git a/ci/github-script/package.json b/ci/github-script/package.json
index 860bb09cdd95..2fabbb6893d3 100644
--- a/ci/github-script/package.json
+++ b/ci/github-script/package.json
@@ -6,5 +6,9 @@
     "@actions/github": "6.0.1",
     "bottleneck": "2.19.5",
     "commander": "14.0.0"
+  },
+  "devDependencies": {
+    "@types/node": "14.18.63",
+    "typescript": "5.9.3"
   }
 }
diff --git a/ci/github-script/tsconfig.json b/ci/github-script/tsconfig.json
new file mode 100644
index 000000000000..aaf959b2b37c
--- /dev/null
+++ b/ci/github-script/tsconfig.json
@@ -0,0 +1,24 @@
+{
+  "compilerOptions": {
+    "allowJs": true,
+    "checkJs": true,
+    "noEmit": true,
+    "skipLibCheck": true,
+    "esModuleInterop": true,
+    "allowSyntheticDefaultImports": true,
+    "strict": false,
+    "noImplicitAny": false,
+    "strictNullChecks": false,
+    "forceConsistentCasingInFileNames": false,
+    "moduleResolution": "node",
+    "resolveJsonModule": true,
+    "target": "ES2023",
+    "module": "commonjs",
+    "lib": ["esnext"],
+    "typeRoots": ["./node_modules/@types"]
+  },
+  "include": [
+    "*.js"
+  ],
+  "exclude": ["node_modules"]
+}
