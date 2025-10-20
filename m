From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/45] fetchDenoDeps: fixes
Date: Mon, 20 Oct 2025 16:53:14 +0000
Message-ID: <453904.patch.c51bbe88af69@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/c51bbe88af69f424af2322e835259c0c6fd5def4
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchDenoDeps-integration-tests/src/fetcher.test.ts   | 6 +++---
 .../src/fileStructureTransformerNpm.test.ts               | 5 ++---
 .../src/fileStructureTransformerVendor.test.ts            | 8 +-------
 .../src/lockfileTransformer.test.ts                       | 2 +-
 .../fetchDenoDeps-integration-tests/src/utils.ts          | 2 +-
 5 files changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
index 9863daa6b9d9..bc0f504accc5 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
@@ -1,5 +1,5 @@
 import { argsToCommand, assertEq, dec, runTests } from "./utils.ts";
-import { Fixture, SetupFn, Test, Vars, VirtualFS } from "./types.d.ts";
+import type { Fixture, SetupFn, Test, Vars, VirtualFS } from "./types.d.ts";
 
 type FetcherFixture = {
   inJsrJsonContent: string;
@@ -60,10 +60,10 @@ const serverConfig = {
 
 const PLACEHOLDER = "$DOMAIN$";
 
-function fixtureFrom(f: FetcherFixture): { fixture: Fixture; preFn: SetupFn } {
+function fixtureFrom(f: FetcherFixture): Omit<Test, "name"> {
   return {
     fixture: _fixtureFrom(f, serverConfig),
-    preFn: startMockServer(serverConfig),
+    setupFn: startMockServer(serverConfig),
   };
 }
 
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
index 94ad33c6c814..13fca0c0e18a 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
@@ -5,13 +5,12 @@ import {
   runTests,
   virtualFileToFs,
 } from "./utils.ts";
-import {
+import type {
   Fixture,
   NestedVirtualFS,
   SetupFn,
   Test,
   Vars,
-  VirtualFile,
   VirtualFS,
 } from "./types.d.ts";
 
@@ -64,7 +63,7 @@ function createArchives(f: FileStructureTransformerFixture): SetupFn {
 
 function fixtureFrom(
   f: FileStructureTransformerFixture,
-): { fixture: Fixture; setupFn: SetupFn } {
+): Omit<Test, "name"> {
   return {
     fixture: _fixtureFrom(f),
     setupFn: createArchives(f),
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
index a0334125a2c3..506ccf5db7dc 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
@@ -1,18 +1,12 @@
 import {
-  argsToCommand,
   assertEq,
-  dec,
   globalPathPrefix,
   runTests,
-  virtualFileToFs,
 } from "./utils.ts";
-import {
+import type {
   Fixture,
-  NestedVirtualFS,
-  SetupFn,
   Test,
   Vars,
-  VirtualFile,
   VirtualFS,
 } from "./types.d.ts";
 
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
index 7551324ea6e6..b240a1b6df60 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
@@ -1,5 +1,5 @@
 import { runTests } from "./utils.ts";
-import { Fixture, Test, Vars } from "./types.d.ts";
+import type { Fixture, Test, Vars } from "./types.d.ts";
 
 type LockfileTransformerFixture = {
   denoLockContent: string;
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
index b6d05a77dc1b..8d5826abeeda 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
@@ -1,4 +1,4 @@
-import { Args, Fixture, SetupFn, TeardownFn, Test, VirtualFile } from "./types.d.ts";
+import type { Args, Fixture, SetupFn, TeardownFn, Test, VirtualFile } from "./types.d.ts";
 
 export const globalPathPrefix = "./testFolder";
 
