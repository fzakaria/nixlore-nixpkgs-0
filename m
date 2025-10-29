From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] importNpmLock: also replace overrides by tgz references
Date: Wed, 29 Oct 2025 03:27:05 +0000
Message-ID: <456663.patch.c65b4082bc70@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663/commits/c65b4082bc7025f93e6db4d5664bf917f6f652e3
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/import-npm-lock/default.nix          |  6 +++
 .../node/test/import-npm-lock/default.nix     |  1 +
 .../import-npm-lock/overrides/default.nix     | 22 +++++++++++
 .../overrides/package/package-lock.json       | 37 +++++++++++++++++++
 .../overrides/package/package.json            | 11 ++++++
 5 files changed, 77 insertions(+)
 create mode 100644 pkgs/build-support/node/test/import-npm-lock/overrides/default.nix
 create mode 100644 pkgs/build-support/node/test/import-npm-lock/overrides/package/package-lock.json
 create mode 100644 pkgs/build-support/node/test/import-npm-lock/overrides/package/package.json

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index 7874dd04d7e0..90edcc0af60b 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -168,6 +168,12 @@ lib.fix (self: {
         }
         // lib.optionalAttrs (package ? devDependencies) {
           devDependencies = mapPackageDependencies package.devDependencies;
+        }
+        // lib.optionalAttrs (package ? overrides) {
+          overrides = mapPackageDependencies package.overrides;
+        }
+        // lib.optionalAttrs (package ? resolutions) {
+          resolutions = mapPackageDependencies package.resolutions;
         };
 
       pname = package.name or "unknown";
diff --git a/pkgs/build-support/node/test/import-npm-lock/default.nix b/pkgs/build-support/node/test/import-npm-lock/default.nix
index 4a3fcd1cded0..197e46ad7b4b 100644
--- a/pkgs/build-support/node/test/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/test/import-npm-lock/default.nix
@@ -1,4 +1,5 @@
 { callPackage }:
 
 {
+  overrides = callPackage ./overrides { };
 }
diff --git a/pkgs/build-support/node/test/import-npm-lock/overrides/default.nix b/pkgs/build-support/node/test/import-npm-lock/overrides/default.nix
new file mode 100644
index 000000000000..ea213b870538
--- /dev/null
+++ b/pkgs/build-support/node/test/import-npm-lock/overrides/default.nix
@@ -0,0 +1,22 @@
+{
+  buildNpmPackage,
+  importNpmLock,
+}:
+
+let
+  src = ./package;
+in
+buildNpmPackage {
+  pname = "overrides-test";
+  version = "1.0.0";
+
+  inherit src;
+
+  npmDeps = importNpmLock {
+    npmRoot = src;
+  };
+
+  npmConfigHook = importNpmLock.npmConfigHook;
+
+  dontNpmBuild = true;
+}
diff --git a/pkgs/build-support/node/test/import-npm-lock/overrides/package/package-lock.json b/pkgs/build-support/node/test/import-npm-lock/overrides/package/package-lock.json
new file mode 100644
index 000000000000..3deea824ee43
--- /dev/null
+++ b/pkgs/build-support/node/test/import-npm-lock/overrides/package/package-lock.json
@@ -0,0 +1,37 @@
+{
+  "name": "overrides-test",
+  "version": "1.0.0",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "name": "overrides-test",
+      "version": "1.0.0",
+      "dependencies": {
+        "is-number": "^6.0.0",
+        "is-odd": "^3.0.0"
+      }
+    },
+    "node_modules/is-number": {
+      "version": "6.0.0",
+      "resolved": "https://registry.npmjs.org/is-number/-/is-number-6.0.0.tgz",
+      "integrity": "sha512-Wu1VHeILBK8KAWJUAiSZQX94GmOE45Rg6/538fKwiloUu21KncEkYGPqob2oSZ5mUT73vLGrHQjKw3KMPwfDzg==",
+      "license": "MIT",
+      "engines": {
+        "node": ">=0.10.0"
+      }
+    },
+    "node_modules/is-odd": {
+      "version": "3.0.1",
+      "resolved": "https://registry.npmjs.org/is-odd/-/is-odd-3.0.1.tgz",
+      "integrity": "sha512-CQpnWPrDwmP1+SMHXZhtLtJv90yiyVfluGsX5iNCVkrhQtU3TQHsUWPG9wkdk9Lgd5yNpAg9jQEo90CBaXgWMA==",
+      "license": "MIT",
+      "dependencies": {
+        "is-number": "^6.0.0"
+      },
+      "engines": {
+        "node": ">=4"
+      }
+    }
+  }
+}
diff --git a/pkgs/build-support/node/test/import-npm-lock/overrides/package/package.json b/pkgs/build-support/node/test/import-npm-lock/overrides/package/package.json
new file mode 100644
index 000000000000..76a516a7b4ab
--- /dev/null
+++ b/pkgs/build-support/node/test/import-npm-lock/overrides/package/package.json
@@ -0,0 +1,11 @@
+{
+  "name": "overrides-test",
+  "version": "1.0.0",
+  "dependencies": {
+    "is-number": "^6.0.0",
+    "is-odd": "^3.0.0"
+  },
+  "overrides": {
+    "is-number": "^6.0.0"
+  }
+}
