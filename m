From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/45] fetchDenoDeps: fixes
Date: Mon, 20 Oct 2025 16:53:15 +0000
Message-ID: <453904.patch.bb60eb544d60@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/bb60eb544d6072363cbe95c92faa71ae01fa8680
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchDenoDeps-integration-tests/src/fetcher.test.ts   | 8 ++++----
 .../src/fileStructureTransformerNpm.test.ts               | 8 ++++----
 .../src/fileStructureTransformerVendor.test.ts            | 8 ++++----
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
index bc0f504accc5..705b1ca7e8c9 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
@@ -82,7 +82,7 @@ function checkOutFetchedFilesFs(f: FetcherFixture) {
   assertEq(
     fetchedFilesFsExpected,
     fetchedFilesFsFromFixture,
-    "outFetchedFilesFS specified in fixture, do not equal outPaths in outVendoredJsonContent and outNpmJsonContent",
+    "outFetchedFilesFS specified in fixture, do not equal outPaths in outJsrJsonContent, outHttpsJsonContent and outNpmJsonContent",
   );
 }
 
@@ -118,7 +118,7 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
     "common-lock-jsr-path": "./jsr.json",
     "common-lock-npm-path": "./npm.json",
     "common-lock-https-path": "./https.json",
-    "in-jsr-registry-url": actualDomain,
+    "jsr-registry-url": actualDomain,
     "out-path-prefix": "./out",
   };
 
@@ -211,7 +211,7 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
   };
 }
 
-const lockfileTransformerTests: Array<Test> = [
+const fetcherTests: Array<Test> = [
   {
     name: "empty",
     ...fixtureFrom({
@@ -1231,4 +1231,4 @@ const lockfileTransformerTests: Array<Test> = [
   },
 ];
 
-runTests(lockfileTransformerTests);
+runTests(fetcherTests);
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
index 13fca0c0e18a..77f49ebcb309 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
@@ -121,8 +121,8 @@ function _fixtureFrom(
   }
 
   const vars: Vars = {
-    "in-path": "./npm.json",
-    "cache-path": "./deno-cache",
+    "common-lock-npm-path": "./npm.json",
+    "deno-dir-path": "./deno-cache",
   };
 
   checkFilesFs(f);
@@ -169,7 +169,7 @@ function _fixtureFrom(
   };
 }
 
-const lockfileTransformerTests: Array<Test> = [
+const fileStructureTransformerNpmTests: Array<Test> = [
   {
     name: "normal",
     ...fixtureFrom(
@@ -271,4 +271,4 @@ const lockfileTransformerTests: Array<Test> = [
   },
 ];
 
-runTests(lockfileTransformerTests);
+runTests(fileStructureTransformerNpmTests);
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
index 506ccf5db7dc..4ab82aefa6c1 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
@@ -85,9 +85,9 @@ function fixtureFrom(
     inputs: {
       args: [
         bin,
-        "common-lock-jsr-path",
+        "--common-lock-jsr-path",
         vars["common-lock-jsr-path"],
-        "common-lock-https-path",
+        "--common-lock-https-path",
         vars["common-lock-https-path"],
         "--deno-dir-path",
         vars["deno-dir-path"],
@@ -132,7 +132,7 @@ function fixtureFrom(
   };
 }
 
-const lockfileTransformerTests: Array<Test> = [
+const fileStructureTransformerVendorTests: Array<Test> = [
   {
     name: "jsr_2_files_1_package",
     fixture: fixtureFrom(
@@ -259,4 +259,4 @@ const lockfileTransformerTests: Array<Test> = [
   },
 ];
 
-runTests(lockfileTransformerTests);
+runTests(fileStructureTransformerVendorTests);
