From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/45] fetchDenoDeps: fix integration tests after refactor
Date: Mon, 20 Oct 2025 16:53:22 +0000
Message-ID: <453904.patch.c217bb619a0c@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/c217bb619a0c59ccff8866297a601d87c3253582
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/fileStructureTransformerNpm.test.ts   | 21 +++--
 .../fileStructureTransformerVendor.test.ts    | 14 +++-
 .../src/lockfileTransformer.test.ts           | 84 +++++++++++++------
 3 files changed, 85 insertions(+), 34 deletions(-)

diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
index 4711dd0b5772..07b789154c53 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
@@ -181,8 +181,11 @@ const fileStructureTransformerNpmTests: Array<Test> = [
         inNpmJsonContent: `[
   {
     "url": "url1",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha512",
+      "encoding": "base64"
+    },
     "meta": {
       "registry": "npm",
       "packageSpecifier": {
@@ -220,8 +223,11 @@ const fileStructureTransformerNpmTests: Array<Test> = [
         inNpmJsonContent: `[
   {
     "url": "url1/archive1.tgz",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha512",
+      "encoding": "base64"
+    },
     "meta": {
       "registry": "npm",
       "packageSpecifier": {
@@ -237,8 +243,11 @@ const fileStructureTransformerNpmTests: Array<Test> = [
   },
   {
     "url": "registry.json",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash2",
+      "algorithm": "sha512",
+      "encoding": "base64"
+    },
     "meta": {
       "registry": "npm",
       "packageSpecifier": {
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
index 39fd64f3b495..e0a3f8f4b9bc 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
@@ -145,8 +145,11 @@ const fileStructureTransformerVendorTests: Array<Test> = [
         inJsrJsonContent: `[
   {
     "url": "https://jsr.io/@scope1/package1/version1/src/file1",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "jsr",
       "packageSpecifier": {
@@ -162,8 +165,11 @@ const fileStructureTransformerVendorTests: Array<Test> = [
   },
   {
     "url": "https://jsr.io/@scope1/package1/version1/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash2",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "jsr",
       "packageSpecifier": {
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
index 2f8a835c587a..f52805263a3e 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
@@ -141,8 +141,11 @@ const lockfileTransformerTests: Array<Test> = [
 [
   {
     "url": "https://jsr.io/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "jsr",
       "packageSpecifier": {
@@ -179,16 +182,22 @@ const lockfileTransformerTests: Array<Test> = [
 [
   {
     "url": "https://url1.com/path",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "url1.com"
     }
   },
   {
     "url": "https://esm.sh/package@version?target=esnext",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash2",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "esm.sh",
       "original_url": "https://esm.sh/package@version?target=esnext"
@@ -196,8 +205,11 @@ const lockfileTransformerTests: Array<Test> = [
   },
   {
     "url": "https://esm.sh/package@version?target=denonext",
-    "hash": "hash3",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash3",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "esm.sh",
       "original_url": "https://esm.sh/package@version"
@@ -225,8 +237,11 @@ const lockfileTransformerTests: Array<Test> = [
 [
   {
     "url": "https://registry.npmjs.org/@scope/package/-/package-version1.tgz",
-    "hash": "hash1",
-    "hashAlgo": "sha512",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha512",
+      "encoding": "base64"
+    },
     "meta": {
       "registry": "npm",
       "packageSpecifier": {
@@ -241,8 +256,11 @@ const lockfileTransformerTests: Array<Test> = [
   },
   {
     "url": "https://registry.npmjs.org/package/-/package-version2.tgz",
-    "hash": "hash2",
-    "hashAlgo": "sha512",
+    "hash": {
+      "string": "hash2",
+      "algorithm": "sha512",
+      "encoding": "base64"
+    },
     "meta": {
       "registry": "npm",
       "packageSpecifier": {
@@ -286,8 +304,11 @@ const lockfileTransformerTests: Array<Test> = [
       commonLockJsrContent: `[
   {
     "url": "https://jsr.io/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "jsr",
       "packageSpecifier": {
@@ -304,8 +325,11 @@ const lockfileTransformerTests: Array<Test> = [
       commonLockNpmContent: `[
   {
     "url": "https://registry.npmjs.org/@scope/package/-/package-version1.tgz",
-    "hash": "hash1",
-    "hashAlgo": "sha512",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha512",
+      "encoding": "base64"
+    },
     "meta": {
       "registry": "npm",
       "packageSpecifier": {
@@ -320,8 +344,11 @@ const lockfileTransformerTests: Array<Test> = [
   },
   {
     "url": "https://registry.npmjs.org/package/-/package-version2.tgz",
-    "hash": "hash2",
-    "hashAlgo": "sha512",
+    "hash": {
+      "string": "hash2",
+      "algorithm": "sha512",
+      "encoding": "base64"
+    },
     "meta": {
       "registry": "npm",
       "packageSpecifier": {
@@ -339,16 +366,22 @@ const lockfileTransformerTests: Array<Test> = [
 [
   {
     "url": "https://url1.com/path",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash1",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "url1.com"
     }
   },
   {
     "url": "https://esm.sh/package@version?target=esnext",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash2",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "esm.sh",
       "original_url": "https://esm.sh/package@version?target=esnext"
@@ -356,8 +389,11 @@ const lockfileTransformerTests: Array<Test> = [
   },
   {
     "url": "https://esm.sh/package@version?target=denonext",
-    "hash": "hash3",
-    "hashAlgo": "sha256",
+    "hash": {
+      "string": "hash3",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
     "meta": {
       "registry": "esm.sh",
       "original_url": "https://esm.sh/package@version"
