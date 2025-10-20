From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/45] fetchDenoDeps: refactor cli args in integration tests
Date: Mon, 20 Oct 2025 16:53:17 +0000
Message-ID: <453904.patch.1065a5e87f76@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/1065a5e87f769d46b177fbf8a113ebc43a041eff
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/deno/src/types.d.ts               | 48 ++++++++---------
 .../src/fetcher.test.ts                       | 53 +++++++++++--------
 .../src/fileStructureTransformerNpm.test.ts   | 22 ++++----
 .../fileStructureTransformerVendor.test.ts    | 39 ++++++++------
 .../src/lockfileTransformer.test.ts           | 40 ++++++++------
 .../src/types.d.ts                            |  6 ++-
 6 files changed, 117 insertions(+), 91 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
index 29eef84c25da..8bdb57a17be5 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
@@ -7,18 +7,18 @@ export type PackageSpecifier = {
   suffix: string | null;
 };
 
-type PathString = string;
-type PackageSpecifierString = string;
-type HashString = string;
+export type PathString = string;
+export type PackageSpecifierString = string;
+export type HashString = string;
 
-type PackageFileIn = {
+export type PackageFileIn = {
   url: UrlString;
   hash: HashString;
   hashAlgo: "sha256" | "sha512";
   meta?: any;
 };
 
-type PackageFileOut = {
+export type PackageFileOut = {
   url: UrlString;
   hash: HashString;
   hashAlgo: "sha256" | "sha512";
@@ -27,13 +27,13 @@ type PackageFileOut = {
   meta?: any;
 };
 
-type CommonLockFormatOut = Array<PackageFileOut>;
+export type CommonLockFormatOut = Array<PackageFileOut>;
 
-type CommonLockFormatIn = Array<PackageFileIn>;
+export type CommonLockFormatIn = Array<PackageFileIn>;
 
 // ==============
 
-type Dependency =
+export type Dependency =
   | {
     type: "static";
     kind: "importType" | "import" | "export";
@@ -51,7 +51,7 @@ type Dependency =
   };
 
 // Rough type modelling of the jsr `<version>_meta.json` file
-type VersionMetaJson = {
+export type VersionMetaJson = {
   manifest: { [filePath: PathString]: { size: number; checksum: HashString } };
   moduleGraph2: {
     [filePath: PathString]: { dependencies?: Array<Dependency> };
@@ -62,14 +62,14 @@ type VersionMetaJson = {
   exports: { [filePath: PathString]: PathString };
 };
 
-type MetaJson = {
+export type MetaJson = {
   name: string;
   scope: string;
   latest: string;
   versions: { [version: string]: Record<PropertyKey, never> };
 };
 
-type RegistryJson = {
+export type RegistryJson = {
   name: string;
   "dist-tags": Record<PropertyKey, never>;
   "_deno.etag": string;
@@ -86,13 +86,13 @@ type RegistryJson = {
 
 // ==============
 
-type RegistryPackageSpecifierString = string;
-type VersionString = string;
-type UrlString = string;
-type Sha512String = string;
-type Sha256String = string;
+export type RegistryPackageSpecifierString = string;
+export type VersionString = string;
+export type UrlString = string;
+export type Sha512String = string;
+export type Sha256String = string;
 
-type NpmPackages = {
+export type NpmPackages = {
   [p: PackageSpecifierString]: {
     integrity: Sha512String;
     os?: Array<string>;
@@ -103,17 +103,17 @@ type NpmPackages = {
     scripts?: boolean;
   };
 };
-type JsrPackages = {
+export type JsrPackages = {
   [p: PackageSpecifierString]: {
     integrity: Sha256String;
     dependencies: Array<PackageSpecifierString>;
   };
 };
-type HttpsPackages = {
+export type HttpsPackages = {
   [url: UrlString]: Sha256String;
 };
 // Rough type modelling of the `deno.lock` file
-type DenoLock = {
+export type DenoLock = {
   specifiers: Record<RegistryPackageSpecifierString, VersionString>;
   version: "3" | "4" | "5";
   jsr: JsrPackages;
@@ -129,11 +129,11 @@ type DenoLock = {
 
 // ==============
 
-type UnparsedArgs<T> = {
+export type UnparsedArgs<T> = {
   [key in keyof T]: UnparsedArg;
 };
-type ParsedArgs<T> = {
+export type ParsedArgs<T> = {
   [key in keyof T]: ParsedArg;
 };
-type UnparsedArg = Omit<ParsedArg, "value">;
-type ParsedArg = { flag: string; defaultValue: string; value: string };
+export type UnparsedArg = Omit<ParsedArg, "value">;
+export type ParsedArg = { flag: string; defaultValue: string; value: string };
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
index 705b1ca7e8c9..50790909997d 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
@@ -114,12 +114,19 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
 
   const actualDomain = `http://${serverConfig.host}:${serverConfig.port}`;
 
-  const vars: Vars = {
-    "common-lock-jsr-path": "./jsr.json",
-    "common-lock-npm-path": "./npm.json",
-    "common-lock-https-path": "./https.json",
-    "jsr-registry-url": actualDomain,
-    "out-path-prefix": "./out",
+  type VarNames = {
+    commonLockJsrPath: null;
+    commonLockNpmPath: null;
+    commonLockHttpsPath: null;
+    jsrRegistryUrl: null;
+    outPathPrefix: null;
+  }
+  const vars: Vars<VarNames> = {
+    commonLockJsrPath: {value:"./jsr.json",flag:"--common-lock-jsr-path"},
+    commonLockNpmPath: {value:"./npm.json",flag:"--common-lock-npm-path"},
+    commonLockHttpsPath: {value:"./https.json",flag:"--common-lock-https-path"},
+    jsrRegistryUrl: {value:actualDomain,flag:"--jsr-registry-url"},
+    outPathPrefix: {value:"./out",flag:"--out-path-prefix"},
   };
 
   checkOutFetchedFilesFs(f);
@@ -139,30 +146,30 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
     inputs: {
       args: [
         bin,
-        "--common-lock-jsr-path",
-        vars["common-lock-jsr-path"],
-        "--common-lock-https-path",
-        vars["common-lock-https-path"],
-        "--common-lock-npm-path",
-        vars["common-lock-npm-path"],
-        "--jsr-registry-url",
-        vars["jsr-registry-url"],
-        "--out-path-prefix",
-        vars["out-path-prefix"],
+        vars.commonLockJsrPath.flag,
+        vars.commonLockJsrPath.value,
+        vars.commonLockNpmPath.flag,
+        vars.commonLockNpmPath.value,
+        vars.commonLockHttpsPath.flag,
+        vars.commonLockHttpsPath.value,
+        vars.jsrRegistryUrl.flag,
+        vars.jsrRegistryUrl.value,
+        vars.outPathPrefix.flag,
+        vars.outPathPrefix.value,
       ],
       files: [
         {
-          path: vars["common-lock-jsr-path"],
+          path: vars.commonLockJsrPath.value,
           isReal: false,
           content: inJsrJsonContent,
         },
         {
-          path: vars["common-lock-npm-path"],
+          path: vars.commonLockNpmPath.value,
           isReal: false,
           content: inNpmJsonContent,
         },
         {
-          path: vars["common-lock-https-path"],
+          path: vars.commonLockHttpsPath.value,
           isReal: false,
           content: inHttpsJsonContent,
         },
@@ -177,17 +184,17 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
       files: {
         expected: [
           {
-            path: `${vars["out-path-prefix"]}/jsr.json`,
+            path: `${vars.outPathPrefix.value}/jsr.json`,
             isReal: false,
             content: JSON.stringify(JSON.parse(outJsrJsonContent), null, 2),
           },
           {
-            path: `${vars["out-path-prefix"]}/npm.json`,
+            path: `${vars.outPathPrefix.value}/npm.json`,
             isReal: false,
             content: JSON.stringify(JSON.parse(outNpmJsonContent), null, 2),
           },
           {
-            path: `${vars["out-path-prefix"]}/https.json`,
+            path: `${vars.outPathPrefix.value}/https.json`,
             isReal: false,
             content: JSON.stringify(
               JSON.parse(outHttpsJsonContent),
@@ -196,7 +203,7 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
             ),
           },
           ...Object.entries(f.outFetchedFilesFS).map(([path, content]) => ({
-            path: `${vars["out-path-prefix"]}/${path}`,
+            path: `${vars.outPathPrefix.value}/${path}`,
             isReal: false,
             content,
           })),
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
index 77f49ebcb309..4711dd0b5772 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
@@ -120,9 +120,13 @@ function _fixtureFrom(
     throw new Error("test expects cli args[0]: binary to execute");
   }
 
-  const vars: Vars = {
-    "common-lock-npm-path": "./npm.json",
-    "deno-dir-path": "./deno-cache",
+  type VarNames = {
+    commonLockNpmPath: null;
+    denoDirPath: null;
+  }
+  const vars: Vars<VarNames> = {
+    commonLockNpmPath: {value:"./npm.json",flag:"--common-lock-npm-path"},
+    denoDirPath: {value:"./deno-cache",flag:"--deno-dir-path"},
   };
 
   checkFilesFs(f);
@@ -131,14 +135,14 @@ function _fixtureFrom(
     inputs: {
       args: [
         bin,
-        "--common-lock-npm-path",
-        vars["common-lock-npm-path"],
-        "--deno-dir-path",
-        vars["deno-dir-path"],
+        vars.commonLockNpmPath.flag,
+        vars.commonLockNpmPath.value,
+        vars.denoDirPath.flag,
+        vars.denoDirPath.value,
       ],
       files: [
         {
-          path: vars["common-lock-npm-path"],
+          path: vars.commonLockNpmPath.value,
           isReal: false,
           content: f.inNpmJsonContent,
         },
@@ -153,7 +157,7 @@ function _fixtureFrom(
       files: {
         expected: [
           ...Object.entries(f.outTransformedFilesFS).map(([path, content]) => ({
-            path: `${vars["deno-dir-path"]}/${path}`,
+            path: `${vars.denoDirPath.value}/${path}`,
             isReal: false,
             content,
           })),
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
index 4ab82aefa6c1..39fd64f3b495 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
@@ -72,36 +72,41 @@ function fixtureFrom(
     return `${Deno.cwd()}/${globalPathPrefix}/${path}`;
   }
 
-  const vars: Vars = {
-    "common-lock-jsr-path": pathToAbs("./jsr.json"),
-    "common-lock-https-path": pathToAbs("./https.json"),
-    "deno-dir-path": pathToAbs("./deno-cache"),
-    "vendor-dir-path": pathToAbs("./vendor"),
+  type VarNames = {
+    commonLockJsrPath: null;
+    commonLockHttpsPath: null;
+    denoDirPath: null;
+    vendorDirPath: null;
+  }
+  const vars: Vars<VarNames> = {
+    commonLockJsrPath: {value:pathToAbs("./jsr.json"),flag:"--common-lock-jsr-path"},
+    commonLockHttpsPath: {value:pathToAbs("./https.json"),flag:"--common-lock-https-path"},
+    denoDirPath: {value:pathToAbs("./deno-cache"),flag:"--deno-dir-path"},
+    vendorDirPath: {value:pathToAbs("./vendor"),flag:"--vendor-dir-path"},
   };
-
   // checkFilesFs(f);
 
   return {
     inputs: {
       args: [
         bin,
-        "--common-lock-jsr-path",
-        vars["common-lock-jsr-path"],
-        "--common-lock-https-path",
-        vars["common-lock-https-path"],
-        "--deno-dir-path",
-        vars["deno-dir-path"],
-        "--vendor-dir-path",
-        vars["vendor-dir-path"],
+        vars.commonLockJsrPath.flag,
+        vars.commonLockJsrPath.value,
+        vars.commonLockHttpsPath.flag,
+        vars.commonLockHttpsPath.value,
+        vars.denoDirPath.flag,
+        vars.denoDirPath.value,
+        vars.vendorDirPath.flag,
+        vars.vendorDirPath.value,
       ],
       files: [
         {
-          path: vars["common-lock-jsr-path"],
+          path: vars.commonLockJsrPath.value,
           isReal: false,
           content: f.inJsrJsonContent,
         },
         {
-          path: vars["common-lock-https-path"],
+          path: vars.commonLockHttpsPath.value,
           isReal: false,
           content: f.inHttpsJsonContent,
         },
@@ -116,7 +121,7 @@ function fixtureFrom(
       files: {
         expected: [
           ...Object.entries(f.outTransformedFilesFS).map(([path, content]) => ({
-            path: `${vars["vendor-dir-path"]}/${path}`,
+            path: `${vars.vendorDirPath.value}/${path}`,
             isReal: false,
             content,
           })),
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
index b240a1b6df60..2f8a835c587a 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
@@ -16,28 +16,34 @@ function fixtureFrom(f: LockfileTransformerFixture): Fixture {
     throw new Error("test expects cli args[0]: binary to execute");
   }
 
-  const vars: Vars = {
-    "deno-lock-path": "./first-deno.lock",
-    "common-lock-jsr-path": "./jsr.json",
-    "common-lock-npm-path": "./npm.json",
-    "common-lock-https-path": "./https.json",
+  type VarNames = {
+    commonLockJsrPath: null;
+    commonLockHttpsPath: null;
+    commonLockNpmPath: null;
+    denoLockPath: null;
+  }
+  const vars: Vars<VarNames> = {
+    commonLockJsrPath: {value:"./jsr.json",flag:"--common-lock-jsr-path"},
+    commonLockHttpsPath: {value:"./https.json",flag:"--common-lock-https-path"},
+    commonLockNpmPath: {value:"./npm.json",flag:"--common-lock-npm-path"},
+    denoLockPath: {value:"./first-deno.lock",flag:"--deno-lock-path"},
   };
 
   return {
     inputs: {
       args: [
         bin,
-        "--deno-lock-path",
-        vars["deno-lock-path"],
-        "--common-lock-jsr-path",
-        vars["common-lock-jsr-path"],
-        "--common-lock-npm-path",
-        vars["common-lock-npm-path"],
-        "--common-lock-https-path",
-        vars["common-lock-https-path"],
+        vars.commonLockJsrPath.flag,
+        vars.commonLockJsrPath.value,
+        vars.commonLockHttpsPath.flag,
+        vars.commonLockHttpsPath.value,
+        vars.commonLockNpmPath.flag,
+        vars.commonLockNpmPath.value,
+        vars.denoLockPath.flag,
+        vars.denoLockPath.value,
       ],
       files: [{
-        path: vars["deno-lock-path"],
+        path: vars.denoLockPath.value,
         isReal: false,
         content: f.denoLockContent,
       }],
@@ -46,17 +52,17 @@ function fixtureFrom(f: LockfileTransformerFixture): Fixture {
       files: {
         expected: [
           {
-            path: vars["common-lock-jsr-path"],
+            path: vars.commonLockJsrPath.value,
             isReal: false,
             content: JSON.stringify(JSON.parse(f.commonLockJsrContent), null, 2),
           },
           {
-            path: vars["common-lock-npm-path"],
+            path: vars.commonLockNpmPath.value,
             isReal: false,
             content: JSON.stringify(JSON.parse(f.commonLockNpmContent), null, 2),
           },
           {
-            path: vars["common-lock-https-path"],
+            path: vars.commonLockHttpsPath.value,
             isReal: false,
             content: JSON.stringify(JSON.parse(f.commonLockHttpsContent), null, 2),
           },
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
index 76cc860d2cbf..5cf55a4bf698 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
@@ -1,5 +1,9 @@
+export type Vars<T> = {
+  [key in keyof T]: Var
+};
+export type Var = { flag: string; value: string };
+
 export type Args = Array<string>;
-export type Vars = Record<string, string>;
 export type VirtualFile = {
   path: string;
   content: string;
