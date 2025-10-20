From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/45] fetchDenoDeps: refactor integrity hash check
Date: Mon, 20 Oct 2025 16:53:21 +0000
Message-ID: <453904.patch.62d97f7777d7@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/62d97f7777d7785246963af08d4f94d91a88473f
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/src/fetcher/fetch-default.test.ts    | 62 +++++++++---------
 .../scripts/deno/src/fetcher/fetch-default.ts | 64 ++++++++++---------
 .../scripts/deno/src/fetcher/fetch-jsr.ts     | 22 ++++---
 .../scripts/deno/src/fetcher/fetch-npm.ts     |  8 ++-
 .../lockfile-transformer.ts                   | 34 +++++-----
 .../scripts/deno/src/types.d.ts               | 14 ++--
 6 files changed, 111 insertions(+), 93 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts
index 601554df2505..b1c746ff48f1 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts
@@ -1,4 +1,4 @@
-import { HashAlgo, HashEnc, HashString } from "../types.d.ts";
+import type { Hash, HashString } from "../types.d.ts";
 import { normalizeHashToSRI } from "./fetch-default.ts";
 
 export function assertEq(a: any, b: any, msg?: string) {
@@ -22,82 +22,82 @@ export function assertEq(a: any, b: any, msg?: string) {
 
 Deno.test("test normalizeHashToSRI", () => {
   type TestCase = {
-    input: { hash: HashString; hashEnc: HashEnc; hashAlgo: HashAlgo };
+    input: Hash;
     expectedOutput: HashString;
   };
 
   const testCases: Array<TestCase> = [{
     input: {
-      "hash":
+      string:
         "b9a4cf361a7c9740ecb75e00b5e2c006bd4e5d40e442d26c5f2760286fa66796",
-      "hashAlgo": "sha256",
-      "hashEnc": "hex",
+      algorithm: "sha256",
+      encoding: "hex",
     },
     expectedOutput: "sha256-uaTPNhp8l0Dst14AteLABr1OXUDkQtJsXydgKG+mZ5Y=",
   }, {
     input: {
-      "hash":
+      string:
         "c698fc32f00cd267c1684b1d413d784260d7e7798f2bf506803e418497d839b5",
-      "hashAlgo": "sha256",
-      "hashEnc": "hex",
+      algorithm: "sha256",
+      encoding: "hex",
     },
     expectedOutput: "sha256-xpj8MvAM0mfBaEsdQT14QmDX53mPK/UGgD5BhJfYObU=",
   }, {
     input: {
-      "hash":
+      string:
         "03ae55d5635e6a4ca894a003d9297cd9cd283af2e7d761dd3de13663849a9423",
-      "hashAlgo": "sha256",
-      "hashEnc": "hex",
+      algorithm: "sha256",
+      encoding: "hex",
     },
     expectedOutput: "sha256-A65V1WNeakyolKAD2Sl82c0oOvLn12HdPeE2Y4SalCM=",
   }, {
     input: {
-      "hash":
+      string:
         "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30",
-      "hashAlgo": "sha256",
-      "hashEnc": "hex",
+      algorithm: "sha256",
+      encoding: "hex",
     },
     expectedOutput: "sha256-tflHHxgwWV5jorfWKCGsgioZ4WiZ5lhHmb5j8XofvDA=",
   }, {
     input: {
-      "hash":
+      string:
         "sha256-0bdd66a72445f07b92cd95089cfc45d22345afc92ec0ff42554f31d5e533114d",
-      "hashAlgo": "sha256",
-      "hashEnc": "hex",
+      algorithm: "sha256",
+      encoding: "hex",
     },
     expectedOutput: "sha256-C91mpyRF8HuSzZUInPxF0iNFr8kuwP9CVU8x1eUzEU0=",
   }, {
     input: {
-      "hash":
+      string:
         "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b",
-      "hashAlgo": "sha256",
-      "hashEnc": "hex",
+      algorithm: "sha256",
+      encoding: "hex",
     },
     expectedOutput: "sha256-4VuavmKeF76QzGIWMn8Dop6uYTNl8TU4N/p0mq0pzns=",
   }, {
     input: {
-      "hash":
+      string:
         "sha512-jif86Xt4RqeqhpjbyEDFPjZQVFzvYg7vfu0MFqON+qwaYXeQhbiXO3Nps5LHzuuAbC7ET/eTwM8wdztDmzby7A==",
-      "hashAlgo": "sha512",
-      "hashEnc": "base64",
+      algorithm: "sha512",
+      encoding: "base64",
     },
     expectedOutput:
       "sha512-jif86Xt4RqeqhpjbyEDFPjZQVFzvYg7vfu0MFqON+qwaYXeQhbiXO3Nps5LHzuuAbC7ET/eTwM8wdztDmzby7A==",
   }, {
     input: {
-      "hash":
+      string:
         "sha512-MIwQGEfVMrbcMetftWD8Jz75xk3nMUPbaDjlDKvs6FQDKEnfTTsgKliMjEt86qlSlXEb6Ba2mk8vPcbGTZOasw==",
-      "hashAlgo": "sha512",
-      "hashEnc": "base64",
+      algorithm: "sha512",
+      encoding: "base64",
     },
     expectedOutput:
       "sha512-MIwQGEfVMrbcMetftWD8Jz75xk3nMUPbaDjlDKvs6FQDKEnfTTsgKliMjEt86qlSlXEb6Ba2mk8vPcbGTZOasw==",
   }, {
     input: {
-      "hash":
+      string:
         "sha512-R5muMcZob3/Jjchn5LcO8jdKwSCbzqmPB6ruBxMcf9kbxtniZHP327s6C37iOfuw8mbKK3cAQa7sEl7afLrQ8A==",
-      "hashAlgo": "sha512",
-      "hashEnc": "base64",
+      algorithm: "sha512",
+      encoding: "base64",
     },
     expectedOutput:
       "sha512-R5muMcZob3/Jjchn5LcO8jdKwSCbzqmPB6ruBxMcf9kbxtniZHP327s6C37iOfuw8mbKK3cAQa7sEl7afLrQ8A==",
@@ -107,9 +107,7 @@ Deno.test("test normalizeHashToSRI", () => {
     assertEq(
       testCase.expectedOutput,
       normalizeHashToSRI(
-        testCase.input.hash,
-        testCase.input.hashAlgo,
-        testCase.input.hashEnc,
+        testCase.input,
       ),
     );
   });
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
index 0456551cd419..12d2637bb0f6 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
@@ -1,6 +1,6 @@
 import type {
-  HashAlgo,
-  HashEnc,
+  Hash,
+  HashAlgorithm,
   HashString,
   PackageFileIn,
   PackageFileOut,
@@ -16,32 +16,38 @@ const keepHeaders = [
   "x-typescript-types",
 ];
 
-export async function makeOutPath(p: PackageFileIn): Promise<string> {
-  const data = new TextEncoder().encode(p.url);
-  const hashBuffer = await crypto.subtle.digest("SHA-256", data);
+export async function bytesToBase64Hash(
+  byteArray: Uint8Array<ArrayBuffer>,
+  cryptoSubtleAlgo: "SHA-256" | "SHA-512",
+): Promise<string> {
+  const hashBuffer = await crypto.subtle.digest(cryptoSubtleAlgo, byteArray);
   const hashArray = new Uint8Array(hashBuffer);
   const base64 = btoa(String.fromCharCode(...hashArray));
-  return base64.replaceAll("/", "_");
+  return base64;
+}
+
+export async function makeOutPath(p: PackageFileIn): Promise<string> {
+  const data = new TextEncoder().encode(p.url);
+  const hash = await bytesToBase64Hash(data, "SHA-256");
+  return hash.replaceAll("/", "_");
 }
 
 export function normalizeHashToSRI(
-  hash: HashString,
-  hashAlgo: HashAlgo,
-  hashEnc: HashEnc,
+  hash: Hash,
 ): HashString {
-  let result: HashString = hash;
-  result = result.replace(`${hashAlgo}-`, "");
+  let result: HashString = hash.string;
+  result = result.replace(`${hash.algorithm}-`, "");
 
-  if (hashEnc === "hex") {
+  if (hash.encoding === "hex") {
     const hex = Uint8Array.fromHex(result);
     result = hex.toBase64();
   }
 
-  result = `${hashAlgo}-${result}`;
+  result = `${hash.algorithm}-${result}`;
   return result;
 }
 
-export function toCryptoSubtleAlgo(hashAlgo: HashAlgo): "SHA-256" | "SHA-512" {
+export function toCryptoSubtleAlgo(hashAlgo: HashAlgorithm): "SHA-256" | "SHA-512" {
   switch (hashAlgo) {
     case "sha256":
       return "SHA-256";
@@ -52,6 +58,20 @@ export function toCryptoSubtleAlgo(hashAlgo: HashAlgo): "SHA-256" | "SHA-512" {
   }
 }
 
+export async function checkHash(
+  filePath: PathString,
+  p: PackageFileIn,
+) {
+  const fileData = await Deno.readFile(filePath);
+  const hash = await bytesToBase64Hash(fileData, toCryptoSubtleAlgo(p.hash.algorithm));
+  const actualIntegrity = `${p.hash.algorithm}-${hash}`;
+  const expectedIntegrity = normalizeHashToSRI(p.hash);
+
+  if (actualIntegrity !== expectedIntegrity) {
+    throw `integrity check failed during fetch to ${p.url}: ${actualIntegrity} !== ${expectedIntegrity}`;
+  }
+}
+
 export async function fetchDefault(
   outPathPrefix: PathString,
   p: PackageFileIn,
@@ -84,21 +104,7 @@ export async function fetchDefault(
 
   await response.body?.pipeTo(file.writable);
 
-  const fileData = Deno.readFileSync(filePath);
-
-  const hashBuffer = await crypto.subtle.digest(
-    toCryptoSubtleAlgo(p.hashAlgo),
-    fileData,
-  );
-  const hashArray = new Uint8Array(hashBuffer);
-  const actualIntegrity = `${p.hashAlgo}-${
-    btoa(String.fromCharCode(...hashArray))
-  }`;
-  const expectedIntegrity = normalizeHashToSRI(p.hash, p.hashAlgo, p.hashEnc);
-
-  if (actualIntegrity !== expectedIntegrity) {
-    throw `integrity check failed during fetch to ${p.url}: ${actualIntegrity} !== ${expectedIntegrity}`;
-  }
+  await checkHash(filePath, p);
 
   return {
     ...p,
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
index 2394b2b33e37..3aa5a7abe2d3 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
@@ -43,7 +43,9 @@ async function fetchVersionMetaJson(
 
 function makeMetaJsonContent(packageSpecifier: PackageSpecifier): MetaJson {
   if (!packageSpecifier.scope) {
-    throw `scope in jsr package required but not found in ${JSON.stringify(packageSpecifier)}`;
+    throw `scope in jsr package required but not found in ${
+      JSON.stringify(packageSpecifier)
+    }`;
   }
 
   return {
@@ -151,12 +153,14 @@ async function fetchJsrPackageFiles(
     outPathPrefix,
     versionMetaJson,
   );
-  for (const [filePath, hash] of Object.entries(files)) {
+  for (const [filePath, integrity] of Object.entries(files)) {
     const packageFile: PackageFileIn = {
       url: makeJsrPackageFileUrl(inJsrRegistryUrl, packageSpecifier, filePath),
-      hash,
-      hashAlgo: "sha256",
-      hashEnc: "hex",
+      hash: {
+        string: integrity,
+        algorithm: "sha256",
+        encoding: "hex",
+      },
       meta: { packageSpecifier },
     };
     resultUnresolved.push(fetchDefault(outPathPrefix, packageFile));
@@ -200,9 +204,11 @@ async function makeMetaJson(
 
   const packageFile: PackageFileOut = {
     url: metaJsonUrl,
-    hash: "",
-    hashAlgo: "sha256",
-    hashEnc: "hex",
+    hash: {
+      string: "",
+      algorithm: "sha256",
+      encoding: "hex",
+    },
     outPath: "",
     meta: structuredClone(versionMetaJson.meta),
   };
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
index 7401c7cf600d..3695bf9e2c37 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
@@ -59,9 +59,11 @@ async function makeRegistryJson(
 
   const packageFile: PackageFileOut = {
     url: registryJsonUrl,
-    hash: "",
-    hashAlgo: "sha256",
-    hashEnc: "hex",
+    hash: {
+      string: "",
+      algorithm: "sha256",
+      encoding: "hex",
+    },
     outPath: "",
     meta: structuredClone(versionRegistryJson.meta),
   };
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
index fae29e372f27..43d4bc71d0da 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
@@ -2,6 +2,7 @@ import { getScopedName, parseArgs } from "../utils.ts";
 import type {
   CommonLockFormatIn,
   DenoLock,
+  Hash,
   PackageFileIn,
   PackageSpecifier,
   ParsedArgs,
@@ -26,7 +27,7 @@ function getConfig(): Config {
     commonLockJsrPath: null;
     commonLockHttpsPath: null;
     commonLockNpmPath: null;
-  };
+  }
 
   const unparsedArgs: UnparsedArgs<ArgNames> = {
     denoLockPath: {
@@ -103,14 +104,14 @@ function makeJsrCommonLock(denolock: DenoLock): CommonLockFormatIn {
     const registry = "jsr";
     packageSpecifier.registry = registry;
     const url = makeVersionMetaJsonUrl(packageSpecifier);
-    const hash = value.integrity;
-    const hashAlgo = "sha256";
-    const hashEnc = "hex";
+    const hash: Hash = {
+      string: value.integrity,
+      algorithm: "sha256",
+      encoding: "hex",
+    };
     result.push({
       url,
       hash,
-      hashAlgo,
-      hashEnc,
       meta: {
         registry,
         packageSpecifier,
@@ -130,14 +131,14 @@ function makeNpmCommonLock(denolock: DenoLock): CommonLockFormatIn {
     const registry = "npm";
     packageSpecifier.registry = registry;
     const url = makeNpmPackageUrl(packageSpecifier);
-    const hash = value.integrity;
-    const hashAlgo = "sha512";
-    const hashEnc = "base64";
+    const hash: Hash = {
+      string: value.integrity,
+      algorithm: "sha512",
+      encoding: "base64",
+    };
     result.push({
       url,
       hash,
-      hashAlgo,
-      hashEnc,
       meta: {
         registry,
         packageSpecifier,
@@ -181,15 +182,16 @@ function makeHttpsCommonLock(denolock: DenoLock): CommonLockFormatIn {
   if (!denolock.remote) {
     return [];
   }
-  Object.entries(denolock.remote).forEach(([url, hash]) => {
+  Object.entries(denolock.remote).forEach(([url, integrity]) => {
     const registry = getRegistry(url);
-    const hashAlgo = "sha256";
-    const hashEnc = "hex";
+    const hash: Hash = {
+      string: integrity,
+      algorithm: "sha256",
+      encoding: "hex",
+    };
     result[url] = transformHttpsPackageFile({
       url,
       hash,
-      hashAlgo,
-      hashEnc,
       meta: {
         registry,
       },
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
index 514c95173b23..126d1821f64f 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
@@ -13,14 +13,18 @@ export type HashString = string;
 
 export type PackageFileIn = Omit<PackageFileOut, "outPath" | "headers">;
 
-export type HashAlgo = "sha256" | "sha512";
-export type HashEnc = "hex" | "base64";
+export type HashAlgorithm = "sha256" | "sha512";
+export type CryptoSubtleHashAlgo = "SHA-256" | "SHA-512";
+export type HashEncoding = "hex" | "base64";
+export type Hash = {
+  string: HashString;
+  algorithm: HashAlgorithm;
+  encoding: HashEncoding;
+}
 
 export type PackageFileOut = {
   url: UrlString;
-  hash: HashString;
-  hashAlgo: HashAlgo;
-  hashEnc: HashEnc;
+  hash: Hash;
   outPath: PathString;
   headers?: Record<string, string>;
   meta?: any;
