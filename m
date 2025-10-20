From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/45] fetchDenoDeps: add integrity checks for deno.lock hashes
Date: Mon, 20 Oct 2025 16:53:20 +0000
Message-ID: <453904.patch.a370fd6bc169@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/a370fd6bc169388b23a0bcbd699a53c95bad7858
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/src/fetcher/fetch-default.test.ts    | 116 ++++++++++++++++++
 .../scripts/deno/src/fetcher/fetch-default.ts |  58 ++++++++-
 .../scripts/deno/src/fetcher/fetch-jsr.ts     |   2 +
 .../scripts/deno/src/fetcher/fetch-npm.ts     |   1 +
 .../deno/src/fetcher/single-fod-fetcher.ts    |   3 +-
 .../file-structure-transformer-npm.ts         |   3 +-
 .../lockfile-transformer.ts                   |   9 +-
 .../scripts/deno/src/types.d.ts               |  18 +--
 .../fetch-deno-deps/scripts/deno/src/utils.ts |  15 +--
 9 files changed, 204 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts
new file mode 100644
index 000000000000..601554df2505
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts
@@ -0,0 +1,116 @@
+import { HashAlgo, HashEnc, HashString } from "../types.d.ts";
+import { normalizeHashToSRI } from "./fetch-default.ts";
+
+export function assertEq(a: any, b: any, msg?: string) {
+  function throwNow() {
+    const aString = typeof a === "object" ? JSON.stringify(a, null, 2) : a;
+    const bString = typeof b === "object" ? JSON.stringify(b, null, 2) : b;
+    const _msg = `Assertion failed:
+"${aString}"
+  ===
+"${bString}"
+`;
+    throw new Error(_msg + (msg || ""));
+  }
+  if (JSON.stringify(a) === JSON.stringify(b)) {
+    return;
+  } else if (a === b) {
+    return;
+  }
+  throwNow();
+}
+
+Deno.test("test normalizeHashToSRI", () => {
+  type TestCase = {
+    input: { hash: HashString; hashEnc: HashEnc; hashAlgo: HashAlgo };
+    expectedOutput: HashString;
+  };
+
+  const testCases: Array<TestCase> = [{
+    input: {
+      "hash":
+        "b9a4cf361a7c9740ecb75e00b5e2c006bd4e5d40e442d26c5f2760286fa66796",
+      "hashAlgo": "sha256",
+      "hashEnc": "hex",
+    },
+    expectedOutput: "sha256-uaTPNhp8l0Dst14AteLABr1OXUDkQtJsXydgKG+mZ5Y=",
+  }, {
+    input: {
+      "hash":
+        "c698fc32f00cd267c1684b1d413d784260d7e7798f2bf506803e418497d839b5",
+      "hashAlgo": "sha256",
+      "hashEnc": "hex",
+    },
+    expectedOutput: "sha256-xpj8MvAM0mfBaEsdQT14QmDX53mPK/UGgD5BhJfYObU=",
+  }, {
+    input: {
+      "hash":
+        "03ae55d5635e6a4ca894a003d9297cd9cd283af2e7d761dd3de13663849a9423",
+      "hashAlgo": "sha256",
+      "hashEnc": "hex",
+    },
+    expectedOutput: "sha256-A65V1WNeakyolKAD2Sl82c0oOvLn12HdPeE2Y4SalCM=",
+  }, {
+    input: {
+      "hash":
+        "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30",
+      "hashAlgo": "sha256",
+      "hashEnc": "hex",
+    },
+    expectedOutput: "sha256-tflHHxgwWV5jorfWKCGsgioZ4WiZ5lhHmb5j8XofvDA=",
+  }, {
+    input: {
+      "hash":
+        "sha256-0bdd66a72445f07b92cd95089cfc45d22345afc92ec0ff42554f31d5e533114d",
+      "hashAlgo": "sha256",
+      "hashEnc": "hex",
+    },
+    expectedOutput: "sha256-C91mpyRF8HuSzZUInPxF0iNFr8kuwP9CVU8x1eUzEU0=",
+  }, {
+    input: {
+      "hash":
+        "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b",
+      "hashAlgo": "sha256",
+      "hashEnc": "hex",
+    },
+    expectedOutput: "sha256-4VuavmKeF76QzGIWMn8Dop6uYTNl8TU4N/p0mq0pzns=",
+  }, {
+    input: {
+      "hash":
+        "sha512-jif86Xt4RqeqhpjbyEDFPjZQVFzvYg7vfu0MFqON+qwaYXeQhbiXO3Nps5LHzuuAbC7ET/eTwM8wdztDmzby7A==",
+      "hashAlgo": "sha512",
+      "hashEnc": "base64",
+    },
+    expectedOutput:
+      "sha512-jif86Xt4RqeqhpjbyEDFPjZQVFzvYg7vfu0MFqON+qwaYXeQhbiXO3Nps5LHzuuAbC7ET/eTwM8wdztDmzby7A==",
+  }, {
+    input: {
+      "hash":
+        "sha512-MIwQGEfVMrbcMetftWD8Jz75xk3nMUPbaDjlDKvs6FQDKEnfTTsgKliMjEt86qlSlXEb6Ba2mk8vPcbGTZOasw==",
+      "hashAlgo": "sha512",
+      "hashEnc": "base64",
+    },
+    expectedOutput:
+      "sha512-MIwQGEfVMrbcMetftWD8Jz75xk3nMUPbaDjlDKvs6FQDKEnfTTsgKliMjEt86qlSlXEb6Ba2mk8vPcbGTZOasw==",
+  }, {
+    input: {
+      "hash":
+        "sha512-R5muMcZob3/Jjchn5LcO8jdKwSCbzqmPB6ruBxMcf9kbxtniZHP327s6C37iOfuw8mbKK3cAQa7sEl7afLrQ8A==",
+      "hashAlgo": "sha512",
+      "hashEnc": "base64",
+    },
+    expectedOutput:
+      "sha512-R5muMcZob3/Jjchn5LcO8jdKwSCbzqmPB6ruBxMcf9kbxtniZHP327s6C37iOfuw8mbKK3cAQa7sEl7afLrQ8A==",
+  }];
+
+  testCases.forEach((testCase) => {
+    assertEq(
+      testCase.expectedOutput,
+      normalizeHashToSRI(
+        testCase.input.hash,
+        testCase.input.hashAlgo,
+        testCase.input.hashEnc,
+      ),
+    );
+  });
+});
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
index b630363e4ab4..0456551cd419 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
@@ -1,4 +1,11 @@
-import type { PackageFileIn, PackageFileOut, PathString } from "../types.d.ts";
+import type {
+  HashAlgo,
+  HashEnc,
+  HashString,
+  PackageFileIn,
+  PackageFileOut,
+  PathString,
+} from "../types.d.ts";
 import { addPrefix } from "../utils.ts";
 
 // https://github.com/denoland/deno_cache_dir/blob/0.23.0/rs_lib/src/local.rs#L802
@@ -17,6 +24,34 @@ export async function makeOutPath(p: PackageFileIn): Promise<string> {
   return base64.replaceAll("/", "_");
 }
 
+export function normalizeHashToSRI(
+  hash: HashString,
+  hashAlgo: HashAlgo,
+  hashEnc: HashEnc,
+): HashString {
+  let result: HashString = hash;
+  result = result.replace(`${hashAlgo}-`, "");
+
+  if (hashEnc === "hex") {
+    const hex = Uint8Array.fromHex(result);
+    result = hex.toBase64();
+  }
+
+  result = `${hashAlgo}-${result}`;
+  return result;
+}
+
+export function toCryptoSubtleAlgo(hashAlgo: HashAlgo): "SHA-256" | "SHA-512" {
+  switch (hashAlgo) {
+    case "sha256":
+      return "SHA-256";
+    case "sha512":
+      return "SHA-512";
+    default:
+      throw `unexpected hashAlgo ${hashAlgo}`;
+  }
+}
+
 export async function fetchDefault(
   outPathPrefix: PathString,
   p: PackageFileIn,
@@ -26,12 +61,14 @@ export async function fetchDefault(
   if (outPath === undefined) {
     outPath = await makeOutPath(p);
   }
-  const file = await Deno.open(addPrefix(outPath, outPathPrefix), {
+  const filePath = addPrefix(outPath, outPathPrefix);
+  const file = await Deno.open(filePath, {
     write: true,
     create: true,
     truncate: true,
   });
   console.log(`fetching ${p.url}`);
+
   const response = await fetch(p.url);
   if (!response.ok) {
     throw `fetch to ${p.url} failed`;
@@ -46,6 +83,23 @@ export async function fetchDefault(
   }
 
   await response.body?.pipeTo(file.writable);
+
+  const fileData = Deno.readFileSync(filePath);
+
+  const hashBuffer = await crypto.subtle.digest(
+    toCryptoSubtleAlgo(p.hashAlgo),
+    fileData,
+  );
+  const hashArray = new Uint8Array(hashBuffer);
+  const actualIntegrity = `${p.hashAlgo}-${
+    btoa(String.fromCharCode(...hashArray))
+  }`;
+  const expectedIntegrity = normalizeHashToSRI(p.hash, p.hashAlgo, p.hashEnc);
+
+  if (actualIntegrity !== expectedIntegrity) {
+    throw `integrity check failed during fetch to ${p.url}: ${actualIntegrity} !== ${expectedIntegrity}`;
+  }
+
   return {
     ...p,
     outPath,
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
index 01b0bc609c71..2394b2b33e37 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
@@ -156,6 +156,7 @@ async function fetchJsrPackageFiles(
       url: makeJsrPackageFileUrl(inJsrRegistryUrl, packageSpecifier, filePath),
       hash,
       hashAlgo: "sha256",
+      hashEnc: "hex",
       meta: { packageSpecifier },
     };
     resultUnresolved.push(fetchDefault(outPathPrefix, packageFile));
@@ -201,6 +202,7 @@ async function makeMetaJson(
     url: metaJsonUrl,
     hash: "",
     hashAlgo: "sha256",
+    hashEnc: "hex",
     outPath: "",
     meta: structuredClone(versionMetaJson.meta),
   };
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
index 10f105836386..7401c7cf600d 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
@@ -61,6 +61,7 @@ async function makeRegistryJson(
     url: registryJsonUrl,
     hash: "",
     hashAlgo: "sha256",
+    hashEnc: "hex",
     outPath: "",
     meta: structuredClone(versionRegistryJson.meta),
   };
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
index 4f2a637092a3..b1bb4cc391fb 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
@@ -10,6 +10,7 @@ import type {
   CommonLockFormatIn,
   CommonLockFormatOut,
   ParsedArgs,
+  ParsedArgsNames,
   PathString,
   UnparsedArgs,
 } from "../types.d.ts";
@@ -27,7 +28,7 @@ type SingleFodFetcherConfig = {
 
 type Config = SingleFodFetcherConfig;
 function getConfig(): Config {
-  type ArgNames = {
+  interface ArgNames extends ParsedArgsNames {
     commonLockJsrPath: null;
     commonLockNpmPath: null;
     commonLockHttpsPath: null;
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
index da6519c45425..a87ceec5f4e9 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
@@ -3,6 +3,7 @@ import type {
   CommonLockFormatOut,
   PackageSpecifier,
   ParsedArgs,
+  ParsedArgsNames,
   PathString,
   UnparsedArgs,
 } from "../types.d.ts";
@@ -17,7 +18,7 @@ type FileTransformerNpmConfig = {
 
 type Config = FileTransformerNpmConfig;
 function getConfig(): Config {
-  type ArgNames = {
+  interface ArgNames extends ParsedArgsNames {
     commonLockNpmPath: null;
     denoDirPath: null;
   };
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
index 1ab6638609c9..fae29e372f27 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
@@ -5,6 +5,7 @@ import type {
   PackageFileIn,
   PackageSpecifier,
   ParsedArgs,
+  ParsedArgsNames,
   PathString,
   UnparsedArgs,
   UrlString,
@@ -20,7 +21,7 @@ type LockfileTransformerConfig = {
 
 type Config = LockfileTransformerConfig;
 function getConfig(): Config {
-  type ArgNames = {
+  interface ArgNames extends ParsedArgsNames {
     denoLockPath: null;
     commonLockJsrPath: null;
     commonLockHttpsPath: null;
@@ -104,10 +105,12 @@ function makeJsrCommonLock(denolock: DenoLock): CommonLockFormatIn {
     const url = makeVersionMetaJsonUrl(packageSpecifier);
     const hash = value.integrity;
     const hashAlgo = "sha256";
+    const hashEnc = "hex";
     result.push({
       url,
       hash,
       hashAlgo,
+      hashEnc,
       meta: {
         registry,
         packageSpecifier,
@@ -129,10 +132,12 @@ function makeNpmCommonLock(denolock: DenoLock): CommonLockFormatIn {
     const url = makeNpmPackageUrl(packageSpecifier);
     const hash = value.integrity;
     const hashAlgo = "sha512";
+    const hashEnc = "base64";
     result.push({
       url,
       hash,
       hashAlgo,
+      hashEnc,
       meta: {
         registry,
         packageSpecifier,
@@ -179,10 +184,12 @@ function makeHttpsCommonLock(denolock: DenoLock): CommonLockFormatIn {
   Object.entries(denolock.remote).forEach(([url, hash]) => {
     const registry = getRegistry(url);
     const hashAlgo = "sha256";
+    const hashEnc = "hex";
     result[url] = transformHttpsPackageFile({
       url,
       hash,
       hashAlgo,
+      hashEnc,
       meta: {
         registry,
       },
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
index 8bdb57a17be5..514c95173b23 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
@@ -11,17 +11,16 @@ export type PathString = string;
 export type PackageSpecifierString = string;
 export type HashString = string;
 
-export type PackageFileIn = {
-  url: UrlString;
-  hash: HashString;
-  hashAlgo: "sha256" | "sha512";
-  meta?: any;
-};
+export type PackageFileIn = Omit<PackageFileOut, "outPath" | "headers">;
+
+export type HashAlgo = "sha256" | "sha512";
+export type HashEnc = "hex" | "base64";
 
 export type PackageFileOut = {
   url: UrlString;
   hash: HashString;
-  hashAlgo: "sha256" | "sha512";
+  hashAlgo: HashAlgo;
+  hashEnc: HashEnc;
   outPath: PathString;
   headers?: Record<string, string>;
   meta?: any;
@@ -129,10 +128,11 @@ export type DenoLock = {
 
 // ==============
 
-export type UnparsedArgs<T> = {
+export type ParsedArgsNames = Record<string, null>;
+export type UnparsedArgs<T extends ParsedArgsNames> = {
   [key in keyof T]: UnparsedArg;
 };
-export type ParsedArgs<T> = {
+export type ParsedArgs<T extends ParsedArgsNames> = {
   [key in keyof T]: ParsedArg;
 };
 export type UnparsedArg = Omit<ParsedArg, "value">;
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
index e86eb8d67ea9..c01d3040763b 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
@@ -1,6 +1,7 @@
-import {
+import type {
   PackageSpecifier,
   ParsedArgs,
+  ParsedArgsNames,
   PathString,
   UnparsedArgs,
 } from "./types.d.ts";
@@ -77,15 +78,15 @@ export function normalizeUnixPath(path: PathString): PathString {
   return (isAbsolute ? "/" : "") + stack.join("/");
 }
 
-function findFlag(flag: string, parsedArgs: UnparsedArgs): string | undefined {
-  return Object.keys(parsedArgs).find((name) => parsedArgs[name].flag === flag);
+function findFlag<T extends ParsedArgsNames>(flag: string, parsedArgs: UnparsedArgs<T>): keyof T | undefined {
+  return Object.keys(parsedArgs).find((name) => parsedArgs[name].flag === flag) as keyof T;
 }
 
-export function parseArgs(
-  unparsedArgs: UnparsedArgs,
+export function parseArgs<T extends ParsedArgsNames>(
+  unparsedArgs: UnparsedArgs<T>,
   denoArgs: string[],
-): ParsedArgs {
-  const result: ParsedArgs = structuredClone(unparsedArgs) as ParsedArgs;
+): ParsedArgs<T> {
+  const result: ParsedArgs<T> = structuredClone(unparsedArgs) as ParsedArgs<T>;
 
   Object.values(result).forEach((parsedArg) => {
     parsedArg.value = parsedArg.defaultValue;
