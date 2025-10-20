From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/45] fetchDenoDeps: rename prefn to setupfn and cleanupfn to teardownfn
Date: Mon, 20 Oct 2025 16:53:10 +0000
Message-ID: <453904.patch.2fad0811777d@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/2fad0811777d9ddd4481f271dddecd72e0229076
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/fetcher.test.ts                          | 14 +++++++-------
 .../src/fileStructureTransformerNpm.test.ts      |  8 ++++----
 .../src/fileStructureTransformerVendor.test.ts   |  2 +-
 .../src/types.d.ts                               |  5 +++--
 .../fetchDenoDeps-integration-tests/src/utils.ts | 16 ++++++++--------
 5 files changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
index 0bb655f30e7e..45d86ccc1edc 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
@@ -1,5 +1,5 @@
 import { argsToCommand, assertEq, dec, runTests } from "./utils.ts";
-import { Fixture, PreFn, Test, Vars, VirtualFS } from "./types.d.ts";
+import { Fixture, SetupFn, Test, Vars, VirtualFS } from "./types.d.ts";
 
 type FetcherFixture = {
   inJsrJsonContent: string;
@@ -21,7 +21,7 @@ type ServerConfig = {
 
 function startMockServer(
   serverConfig: ServerConfig,
-): PreFn {
+): SetupFn {
   return async () => {
     await Deno.mkdir(serverConfig.root, { recursive: true });
     const command = argsToCommand([
@@ -36,8 +36,8 @@ function startMockServer(
     console.log("starting server");
     const p = command.spawn();
     p.stdin.close();
-    const cleanupFn = async () => {
-      console.log("cleanup server");
+    const teardownFn = async () => {
+      console.log("teardown server");
       p.kill();
 
       const { code, stdout, stderr } = await p.output();
@@ -45,9 +45,9 @@ function startMockServer(
       console.log(dec.decode(stderr));
       // assertEq(code, 0);
 
-      console.log("cleanup server done");
+      console.log("teardown server done");
     };
-    return cleanupFn;
+    return teardownFn;
   };
 }
 
@@ -59,7 +59,7 @@ const serverConfig = {
 
 const PLACEHOLDER = "$DOMAIN$";
 
-function fixtureFrom(f: FetcherFixture): { fixture: Fixture; preFn: PreFn } {
+function fixtureFrom(f: FetcherFixture): { fixture: Fixture; preFn: SetupFn } {
   return {
     fixture: _fixtureFrom(f, serverConfig),
     preFn: startMockServer(serverConfig),
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
index f2cd137bf5ee..91a0fc9b383f 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
@@ -8,7 +8,7 @@ import {
 import {
   Fixture,
   NestedVirtualFS,
-  PreFn,
+  SetupFn,
   Test,
   Vars,
   VirtualFile,
@@ -52,7 +52,7 @@ async function toArchive(
   assertEq(code, 0, "archiving failed");
 }
 
-function createArchives(f: FileStructureTransformerFixture): PreFn {
+function createArchives(f: FileStructureTransformerFixture): SetupFn {
   return async () => {
     await Promise.all(
       Object.entries(f.inFetchedFilesFS).map(([path, archiveFS]) =>
@@ -64,10 +64,10 @@ function createArchives(f: FileStructureTransformerFixture): PreFn {
 
 function fixtureFrom(
   f: FileStructureTransformerFixture,
-): { fixture: Fixture; preFn: PreFn } {
+): { fixture: Fixture; setupFn: SetupFn } {
   return {
     fixture: _fixtureFrom(f),
-    preFn: createArchives(f),
+    setupFn: createArchives(f),
   };
 }
 
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
index ec7d64f8fd22..9e7a7de17ab2 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
@@ -9,7 +9,7 @@ import {
 import {
   Fixture,
   NestedVirtualFS,
-  PreFn,
+  SetupFn,
   Test,
   Vars,
   VirtualFile,
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
index 16eee4165be5..76cc860d2cbf 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
@@ -26,11 +26,12 @@ export type Fixture = {
     };
   };
 };
-export type PreFn = () => Promise<(() => Promise<void>) | void>;
+export type TeardownFn = () => Promise<void>;
+export type SetupFn = () => Promise<TeardownFn | void>;
 export type Test = {
   name: string;
   fixture: Fixture;
-  preFn?: PreFn;
+  setupFn?: SetupFn;
 };
 export type VirtualFS = Record<string, string>;
 export type NestedVirtualFS = Record<string, VirtualFS>;
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
index c329c537b751..b6d05a77dc1b 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
@@ -1,4 +1,4 @@
-import { Args, Fixture, Test, VirtualFile } from "./types.d.ts";
+import { Args, Fixture, SetupFn, TeardownFn, Test, VirtualFile } from "./types.d.ts";
 
 export const globalPathPrefix = "./testFolder";
 
@@ -137,7 +137,7 @@ export function assertEq(a: any, b: any, msg?: string) {
 
 async function runTest(
   f: Fixture,
-  preFn?: () => Promise<(() => Promise<void>) | void>,
+  setupFn?: SetupFn,
 ) {
   try {
     await Deno.remove("testFolder", { recursive: true });
@@ -145,9 +145,9 @@ async function runTest(
   }
   await Deno.mkdir("testFolder", { recursive: true });
   Deno.chdir("testFolder");
-  let cleanupFn: (() => Promise<void>) | void = async () => {};
-  if (preFn !== undefined) {
-    cleanupFn = await preFn();
+  let teardownFn: TeardownFn | void = async () => {};
+  if (setupFn !== undefined) {
+    teardownFn = await setupFn();
   }
 
   try {
@@ -192,8 +192,8 @@ async function runTest(
       await fancyDiff(actual, expected);
     }));
   } finally {
-    if (cleanupFn) {
-      await cleanupFn();
+    if (teardownFn) {
+      await teardownFn();
     }
     Deno.chdir("..");
   }
@@ -205,7 +205,7 @@ export function runTests(
   tests.forEach((test) => {
     Deno.test({
       name: test.name,
-      fn: async () => await runTest(test.fixture, test.preFn),
+      fn: async () => await runTest(test.fixture, test.setupFn),
     });
   });
 }
