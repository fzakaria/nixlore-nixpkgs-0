From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/45] fetchDenoDeps: rename fetch-default to fetch-common
Date: Mon, 20 Oct 2025 16:53:28 +0000
Message-ID: <453904.patch.17d7ee8d367d@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/17d7ee8d367d5e67405695a2515f15c05214cd45
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/deno/src/fetcher/fetch-common.ts  | 117 ++++++++++++++++++
 .../scripts/deno/src/fetcher/fetch-default.ts | 113 -----------------
 .../scripts/deno/src/fetcher/fetch-https.ts   |   4 +-
 .../scripts/deno/src/fetcher/fetch-jsr.ts     |   8 +-
 .../scripts/deno/src/fetcher/fetch-npm.ts     |   6 +-
 5 files changed, 126 insertions(+), 122 deletions(-)
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts
 delete mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts
new file mode 100644
index 000000000000..9a4f2a78c702
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts
@@ -0,0 +1,117 @@
+// TODO: jsdoc one top level doc comment per file, document what the file is, refer to the readme
+// TODO: rename fetcher-default to fetcher-common
+// TODO: document functions, what do they do in a few sentences
+import type {
+  Hash,
+  HashAlgorithm,
+  HashEncoding,
+  HashString,
+  PackageFileIn,
+  PackageFileOut,
+  PathString,
+} from "../types.d.ts";
+import { addPrefix } from "../utils.ts";
+
+// TODO: document better
+// https://github.com/denoland/deno_cache_dir/blob/0.23.0/rs_lib/src/local.rs#L802
+const keepHeaders = [
+  "content-type",
+  "location",
+  "x-deno-warning",
+  "x-typescript-types",
+];
+
+export async function bytesToHash(
+  byteArray: Uint8Array<ArrayBuffer>,
+  cryptoSubtleAlgo: "SHA-256" | "SHA-512",
+  encoding: HashEncoding,
+): Promise<string> {
+  const hashBuffer = await crypto.subtle.digest(cryptoSubtleAlgo, byteArray);
+  const hashArray = new Uint8Array(hashBuffer);
+  switch (encoding) {
+    case "base64":
+      return hashArray.toBase64();
+    case "hex":
+      return hashArray.toHex();
+    default:
+      throw `unexpected HashEncoding ${encoding}`;
+  }
+}
+
+export async function makeOutPath(p: PackageFileIn): Promise<string> {
+  const data = new TextEncoder().encode(p.url);
+  const hash = await bytesToHash(data, "SHA-256", "base64");
+  return hash.replaceAll("/", "_");
+}
+
+export function normalizeHashPrefix(
+  hash: Hash,
+): HashString {
+  return hash.string.replace(`${hash.algorithm}-`, "");
+}
+
+export function toCryptoSubtleAlgo(hashAlgo: HashAlgorithm) {
+  switch (hashAlgo) {
+    case "sha256":
+      return "SHA-256" as const;
+    case "sha512":
+      return "SHA-512" as const;
+    default:
+      throw `unexpected hashAlgo ${hashAlgo}`;
+  }
+}
+
+export async function checkHash(
+  filePath: PathString,
+  p: PackageFileIn,
+) {
+  const fileData = await Deno.readFile(filePath);
+  const hash = await bytesToHash(fileData, toCryptoSubtleAlgo(p.hash.algorithm), p.hash.encoding);
+  const actualIntegrity = hash;
+  const expectedIntegrity = normalizeHashPrefix(p.hash);
+
+  if (actualIntegrity !== expectedIntegrity) {
+    throw `integrity check failed during fetch to ${p.url}: ${actualIntegrity} !== ${expectedIntegrity}`
+  }
+}
+
+export async function fetchCommon(
+  outPathPrefix: PathString,
+  p: PackageFileIn,
+  outPath_?: PathString,
+): Promise<PackageFileOut> {
+  let outPath = outPath_;
+  if (outPath === undefined) {
+    outPath = await makeOutPath(p);
+  }
+  const filePath = addPrefix(outPath, outPathPrefix);
+  const file = await Deno.open(filePath, {
+    write: true,
+    create: true,
+    truncate: true,
+  });
+  console.log(`fetching ${p.url}`);
+
+  const response = await fetch(p.url);
+  if (!response.ok) {
+    throw `fetch to ${p.url} failed`;
+  }
+  const headers: Record<string, string> = {};
+
+  for (const [key, value] of response.headers.entries()) {
+    const keyLower = key.toLowerCase();
+    if (keepHeaders.includes(keyLower)) {
+      headers[keyLower] = value;
+    }
+  }
+
+  await response.body?.pipeTo(file.writable);
+
+  await checkHash(filePath, p);
+
+  return {
+    ...p,
+    outPath,
+    headers,
+  };
+}
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
deleted file mode 100644
index 9852c86b290b..000000000000
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
+++ /dev/null
@@ -1,113 +0,0 @@
-import type {
-  Hash,
-  HashAlgorithm,
-  HashEncoding,
-  HashString,
-  PackageFileIn,
-  PackageFileOut,
-  PathString,
-} from "../types.d.ts";
-import { addPrefix } from "../utils.ts";
-
-// https://github.com/denoland/deno_cache_dir/blob/0.23.0/rs_lib/src/local.rs#L802
-const keepHeaders = [
-  "content-type",
-  "location",
-  "x-deno-warning",
-  "x-typescript-types",
-];
-
-export async function bytesToHash(
-  byteArray: Uint8Array<ArrayBuffer>,
-  cryptoSubtleAlgo: "SHA-256" | "SHA-512",
-  encoding: HashEncoding,
-): Promise<string> {
-  const hashBuffer = await crypto.subtle.digest(cryptoSubtleAlgo, byteArray);
-  const hashArray = new Uint8Array(hashBuffer);
-  switch (encoding) {
-    case "base64":
-      return hashArray.toBase64();
-    case "hex":
-      return hashArray.toHex();
-    default:
-      throw `unexpected HashEncoding ${encoding}`;
-  }
-}
-
-export async function makeOutPath(p: PackageFileIn): Promise<string> {
-  const data = new TextEncoder().encode(p.url);
-  const hash = await bytesToHash(data, "SHA-256", "base64");
-  return hash.replaceAll("/", "_");
-}
-
-export function normalizeHashPrefix(
-  hash: Hash,
-): HashString {
-  return hash.string.replace(`${hash.algorithm}-`, "");
-}
-
-export function toCryptoSubtleAlgo(hashAlgo: HashAlgorithm): "SHA-256" | "SHA-512" {
-  switch (hashAlgo) {
-    case "sha256":
-      return "SHA-256";
-    case "sha512":
-      return "SHA-512";
-    default:
-      throw `unexpected hashAlgo ${hashAlgo}`;
-  }
-}
-
-export async function checkHash(
-  filePath: PathString,
-  p: PackageFileIn,
-) {
-  const fileData = await Deno.readFile(filePath);
-  const hash = await bytesToHash(fileData, toCryptoSubtleAlgo(p.hash.algorithm), p.hash.encoding);
-  const actualIntegrity = hash;
-  const expectedIntegrity = normalizeHashPrefix(p.hash);
-
-  if (actualIntegrity !== expectedIntegrity) {
-    throw `integrity check failed during fetch to ${p.url}: ${actualIntegrity} !== ${expectedIntegrity}`
-  }
-}
-
-export async function fetchDefault(
-  outPathPrefix: PathString,
-  p: PackageFileIn,
-  outPath_?: PathString,
-): Promise<PackageFileOut> {
-  let outPath = outPath_;
-  if (outPath === undefined) {
-    outPath = await makeOutPath(p);
-  }
-  const filePath = addPrefix(outPath, outPathPrefix);
-  const file = await Deno.open(filePath, {
-    write: true,
-    create: true,
-    truncate: true,
-  });
-  console.log(`fetching ${p.url}`);
-
-  const response = await fetch(p.url);
-  if (!response.ok) {
-    throw `fetch to ${p.url} failed`;
-  }
-  const headers: Record<string, string> = {};
-
-  for (const [key, value] of response.headers.entries()) {
-    const keyLower = key.toLowerCase();
-    if (keepHeaders.includes(keyLower)) {
-      headers[keyLower] = value;
-    }
-  }
-
-  await response.body?.pipeTo(file.writable);
-
-  await checkHash(filePath, p);
-
-  return {
-    ...p,
-    outPath,
-    headers,
-  };
-}
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
index 656b4c110206..355a3708f25d 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
@@ -3,7 +3,7 @@ import type {
   CommonLockFormatOut,
   PathString,
 } from "../types.d.ts";
-import { fetchDefault } from "./fetch-default.ts";
+import { fetchCommon } from "./fetch-common.ts";
 
 export async function fetchAllHttps(
   outPathPrefix: PathString,
@@ -11,7 +11,7 @@ export async function fetchAllHttps(
 ): Promise<CommonLockFormatOut> {
   let result: CommonLockFormatOut = [];
   const resultUnresolved = commonLockfileHttps.map((p) =>
-    fetchDefault(outPathPrefix, p)
+    fetchCommon(outPathPrefix, p)
   );
 
   await Promise.all(resultUnresolved).then((packageFiles) => {
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
index 3aa5a7abe2d3..fe53fb61a9b3 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
@@ -1,4 +1,4 @@
-import { fetchDefault, makeOutPath } from "./fetch-default.ts";
+import { fetchCommon, makeOutPath } from "./fetch-common.ts";
 import {
   addPrefix,
   getBasePath,
@@ -38,7 +38,7 @@ async function fetchVersionMetaJson(
   outPathPrefix: PathString,
   versionMetaJson: PackageFileIn,
 ): Promise<PackageFileOut> {
-  return await fetchDefault(outPathPrefix, versionMetaJson);
+  return await fetchCommon(outPathPrefix, versionMetaJson);
 }
 
 function makeMetaJsonContent(packageSpecifier: PackageSpecifier): MetaJson {
@@ -163,7 +163,7 @@ async function fetchJsrPackageFiles(
       },
       meta: { packageSpecifier },
     };
-    resultUnresolved.push(fetchDefault(outPathPrefix, packageFile));
+    resultUnresolved.push(fetchCommon(outPathPrefix, packageFile));
   }
   result = await Promise.all(resultUnresolved);
   return result;
@@ -297,7 +297,7 @@ export async function fetchAllJsr(
 
   for (const metaJson of Object.values(metaJsons)) {
     resultUnresolved.push(Promise.resolve([metaJson.packageFile]));
-    // the other files are written in fetchDefault, but we need to write the registryJsons, too
+    // the other files are written in fetchCommon, but we need to write the registryJsons, too
     await writeMetaJson(outPathPrefix, metaJson);
   }
 
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
index 3695bf9e2c37..6e15aba91fcd 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
@@ -1,4 +1,4 @@
-import { fetchDefault, makeOutPath } from "./fetch-default.ts";
+import { fetchCommon, makeOutPath } from "./fetch-common.ts";
 import { addPrefix, getScopedName } from "../utils.ts";
 import type {
   CommonLockFormatIn,
@@ -41,7 +41,7 @@ export async function fetchNpm(
   packageFile: PackageFileIn,
 ): Promise<Array<PackageFileOut>> {
   const result: Array<PackageFileOut> = [];
-  result[0] = await fetchDefault(outPathPrefix, packageFile);
+  result[0] = await fetchCommon(outPathPrefix, packageFile);
   return result;
 }
 
@@ -140,7 +140,7 @@ export async function fetchAllNpm(
 
   for (const registryJson of Object.values(registryJsons)) {
     resultUnresolved.push(Promise.resolve([registryJson.packageFile]));
-    // the other files are written in fetchDefault, but we need to write the registryJsons, too
+    // the other files are written in fetchCommon, but we need to write the registryJsons, too
     await writeRegistryJson(outPathPrefix, registryJson);
   }
 
