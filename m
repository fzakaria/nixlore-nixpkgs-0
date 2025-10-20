From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/45] fetchDenoDeps: improve doc comments in code
Date: Mon, 20 Oct 2025 16:53:35 +0000
Message-ID: <453904.patch.cf4f58613374@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/cf4f58613374d388fabef3adda3b028566f94417
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/deno/src/fetcher/fetch-common.ts  | 35 +++++++++-----
 .../scripts/deno/src/fetcher/fetch-https.ts   |  7 ++-
 .../scripts/deno/src/fetcher/fetch-jsr.ts     | 46 +++++++++++++++++--
 .../scripts/deno/src/fetcher/fetch-npm.ts     | 31 +++++++++++--
 .../deno/src/fetcher/single-fod-fetcher.ts    |  5 ++
 .../file-structure-transformer-npm.ts         | 23 ++++++++--
 .../lockfile-transformer.ts                   | 30 ++++++++++--
 .../src/main.rs                               | 11 +++--
 8 files changed, 159 insertions(+), 29 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts
index 9a4f2a78c702..347ac6b03c9b 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-common.ts
@@ -1,6 +1,7 @@
-// TODO: jsdoc one top level doc comment per file, document what the file is, refer to the readme
-// TODO: rename fetcher-default to fetcher-common
-// TODO: document functions, what do they do in a few sentences
+/**
+ * the common fetcher implementation used by the jsr, npm and https fetchers
+ */
+
 import type {
   Hash,
   HashAlgorithm,
@@ -12,8 +13,11 @@ import type {
 } from "../types.d.ts";
 import { addPrefix } from "../utils.ts";
 
-// TODO: document better
-// https://github.com/denoland/deno_cache_dir/blob/0.23.0/rs_lib/src/local.rs#L802
+/**
+ * we need to keep these headers for the manifest.json later
+ * see readme.me -> `manifest.json`
+ * https://github.com/denoland/deno_cache_dir/blob/0.23.0/rs_lib/src/local.rs#L802
+ */
 const keepHeaders = [
   "content-type",
   "location",
@@ -61,26 +65,35 @@ export function toCryptoSubtleAlgo(hashAlgo: HashAlgorithm) {
   }
 }
 
-export async function checkHash(
+export async function verifyIntegrity(
   filePath: PathString,
   p: PackageFileIn,
 ) {
   const fileData = await Deno.readFile(filePath);
-  const hash = await bytesToHash(fileData, toCryptoSubtleAlgo(p.hash.algorithm), p.hash.encoding);
+  const hash = await bytesToHash(
+    fileData,
+    toCryptoSubtleAlgo(p.hash.algorithm),
+    p.hash.encoding,
+  );
   const actualIntegrity = hash;
   const expectedIntegrity = normalizeHashPrefix(p.hash);
 
   if (actualIntegrity !== expectedIntegrity) {
-    throw `integrity check failed during fetch to ${p.url}: ${actualIntegrity} !== ${expectedIntegrity}`
+    throw `integrity check failed during fetch to ${p.url}: ${actualIntegrity} !== ${expectedIntegrity}`;
   }
 }
 
+/**
+ * fetch the file at `p.url`,
+ * write it directly to disc,
+ * and validate the checksum against `p.hash`
+ */
 export async function fetchCommon(
   outPathPrefix: PathString,
   p: PackageFileIn,
-  outPath_?: PathString,
+  outPathOverride?: PathString,
 ): Promise<PackageFileOut> {
-  let outPath = outPath_;
+  let outPath = outPathOverride;
   if (outPath === undefined) {
     outPath = await makeOutPath(p);
   }
@@ -107,7 +120,7 @@ export async function fetchCommon(
 
   await response.body?.pipeTo(file.writable);
 
-  await checkHash(filePath, p);
+  await verifyIntegrity(filePath, p);
 
   return {
     ...p,
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
index 355a3708f25d..354eb0f8b053 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
@@ -1,3 +1,7 @@
+/**
+ * fetcher implementation for https dependencies
+ */
+
 import type {
   CommonLockFormatIn,
   CommonLockFormatOut,
@@ -17,8 +21,7 @@ export async function fetchAllHttps(
   await Promise.all(resultUnresolved).then((packageFiles) => {
     const fixedUrlPackageFiles = packageFiles.map((p) => {
       // special case for esm.sh packages,
-      // to fetch the files, we need to use the modified url with the `?target=denonext` query param
-      // however for deno to later resolve the packages properly, we need the original url
+      // see readme.md -> `esm.sh`
       if (p?.meta?.original_url) {
         p.url = p.meta.original_url;
       }
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
index fe53fb61a9b3..420c5d9f85ff 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
@@ -1,3 +1,8 @@
+/**
+ * fetcher implementation for jsr dependencies
+ * see readme.md -> "JSR Packages"
+ */
+
 import { fetchCommon, makeOutPath } from "./fetch-common.ts";
 import {
   addPrefix,
@@ -17,6 +22,9 @@ import type {
   VersionMetaJson,
 } from "../types.d.ts";
 
+/**
+ * see readme.md -> "The actual package files"
+ */
 function makeJsrPackageFileUrl(
   inJsrRegistryUrl: string,
   packageSpecifier: PackageSpecifier,
@@ -27,6 +35,9 @@ function makeJsrPackageFileUrl(
   }/${packageSpecifier.version}${filePath}`;
 }
 
+/**
+ * see readme.md -> "`meta.json`"
+ */
 function makeMetaJsonUrl(
   inJsrRegistryUrl: string,
   packageSpecifier: PackageSpecifier,
@@ -34,6 +45,9 @@ function makeMetaJsonUrl(
   return `${inJsrRegistryUrl}/${getScopedName(packageSpecifier)}/meta.json`;
 }
 
+/**
+ * see readme.md -> "`<version>_meta.json`"
+ */
 async function fetchVersionMetaJson(
   outPathPrefix: PathString,
   versionMetaJson: PackageFileIn,
@@ -41,6 +55,9 @@ async function fetchVersionMetaJson(
   return await fetchCommon(outPathPrefix, versionMetaJson);
 }
 
+/**
+ * see readme.md -> "`meta.json`"
+ */
 function makeMetaJsonContent(packageSpecifier: PackageSpecifier): MetaJson {
   if (!packageSpecifier.scope) {
     throw `scope in jsr package required but not found in ${
@@ -56,6 +73,9 @@ function makeMetaJsonContent(packageSpecifier: PackageSpecifier): MetaJson {
   };
 }
 
+/**
+ * see readme.md -> "The actual package files"
+ */
 async function getFilesAndHashesUsingModuleGraph(
   outPathPrefix: PathString,
   versionMetaJson: PackageFileOut,
@@ -79,7 +99,7 @@ async function getFilesAndHashesUsingModuleGraph(
     }`;
   }
 
-  // see `readme.md`
+  // see readme.md -> "The actual package files"
   const importers = Object.keys(moduleGraph);
   const exported = Object.values(exports).map((v) => v.replace(/^\.\//, "/"));
   const imported: Array<string> = [];
@@ -141,6 +161,11 @@ async function getFilesAndHashesUsingModuleGraph(
   return result;
 }
 
+/**
+ * fetch all package files for a given jsr package
+ * first parse the <version>_meta.json to extract the files paths from the module graph
+ * then fetch all those entries
+ */
 async function fetchJsrPackageFiles(
   outPathPrefix: PathString,
   inJsrRegistryUrl: string,
@@ -149,11 +174,11 @@ async function fetchJsrPackageFiles(
 ): Promise<Array<PackageFileOut>> {
   let result: Array<PackageFileOut> = [];
   const resultUnresolved: Array<Promise<PackageFileOut>> = [];
-  const files = await getFilesAndHashesUsingModuleGraph(
+  const filesAndHashes = await getFilesAndHashesUsingModuleGraph(
     outPathPrefix,
     versionMetaJson,
   );
-  for (const [filePath, integrity] of Object.entries(files)) {
+  for (const [filePath, integrity] of Object.entries(filesAndHashes)) {
     const packageFile: PackageFileIn = {
       url: makeJsrPackageFileUrl(inJsrRegistryUrl, packageSpecifier, filePath),
       hash: {
@@ -169,6 +194,11 @@ async function fetchJsrPackageFiles(
   return result;
 }
 
+/**
+ * fetch a jsr package
+ * first fetch the <version>_meta.json
+ * then fetch all the package files
+ */
 export async function fetchJsr(
   outPathPrefix: PathString,
   inJsrRegistryUrl: string,
@@ -194,6 +224,11 @@ type MetaJsonsData = Record<
   string,
   { content: MetaJson; packageFile: PackageFileOut }
 >;
+
+/**
+ * we don't fetch the meta.json file, but construct it
+ * see readme.md -> "`meta.json`"
+ */
 async function makeMetaJson(
   inJsrRegistryUrl: string,
   versionMetaJson: PackageFileIn,
@@ -261,6 +296,11 @@ async function writeMetaJson(
   await Deno.writeFile(path, data, { create: true });
 }
 
+/**
+ * fetch all jsr dependencies in the given commonlock object
+ * and construct their respective `meta.json` files
+ * see readme.md -> "JSR Packages"
+ */
 export async function fetchAllJsr(
   outPathPrefix: PathString,
   commonLockfileJsr: CommonLockFormatIn,
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
index 6e15aba91fcd..b3d34b10909a 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
@@ -1,3 +1,8 @@
+/**
+ * fetcher implementation for npm dependencies
+ * see readme.md -> "NPM Packages"
+ */
+
 import { fetchCommon, makeOutPath } from "./fetch-common.ts";
 import { addPrefix, getScopedName } from "../utils.ts";
 import type {
@@ -10,13 +15,19 @@ import type {
   RegistryJson,
 } from "../types.d.ts";
 
+/**
+ * see readme.md -> "`registry.json`"
+ */
 function makeRegistryJsonUrl(packageSpecifier: PackageSpecifier): string {
-  // not a real url, needs to be unique per scope+name, but not unique per version
+  // not a real url, needs to be unique per scope+name, but cannot be unique per version
   return `${getScopedName(packageSpecifier)}/registry.json`;
 }
 
-// deno uses a subset of the json file available at `https://registry.npmjs.org/<packageName>` and calls it registry.json
-// here we construct a registry.json file from the information we have. we only use the bare minimum of necessary keys and values.
+/**
+ * deno uses a subset of the json file available at `https://registry.npmjs.org/<packageName>` and calls it registry.json
+ * here we construct a registry.json file from the information we have. we only use the bare minimum of necessary keys and values.
+ * see readme.md -> "`registry.json`"
+ */
 function makeRegistryJsonContent(
   packageSpecifier: PackageSpecifier,
 ): RegistryJson {
@@ -36,6 +47,10 @@ function makeRegistryJsonContent(
   };
 }
 
+/**
+ * for an npm package, we just need to fetch a single tarball
+ * see readme.md -> "Package `tarball`"
+ */
 export async function fetchNpm(
   outPathPrefix: PathString,
   packageFile: PackageFileIn,
@@ -50,6 +65,11 @@ type RegistryJsonsData = Record<
   string,
   { content: RegistryJson; packageFile: PackageFileOut }
 >;
+
+/**
+ * we don't fetch the registry.json file, but construct it
+ * see readme.md -> "`registry.json`"
+ */
 async function makeRegistryJson(
   versionRegistryJson: PackageFileIn,
   packageSpecifier: PackageSpecifier,
@@ -119,6 +139,11 @@ async function writeRegistryJson(
   await Deno.writeFile(path, data, { create: true });
 }
 
+/**
+ * fetch all npm dependencies in the given commonlock object
+ * and construct their respective `registry.json` files
+ * see readme.md -> "NPM Packages"
+ */
 export async function fetchAllNpm(
   outPathPrefix: PathString,
   commonLockfileNpm: CommonLockFormatIn,
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
index d64a3cd3f6e0..59bf684ca2fb 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
@@ -1,3 +1,8 @@
+/**
+ * cli entrypoint for the fetcher
+ * see readme.md -> "Architecture"
+ */
+
 import { fetchAllJsr } from "./fetch-jsr.ts";
 import { fetchAllNpm } from "./fetch-npm.ts";
 import { addPrefix, getFileName, parseArgs } from "../utils.ts";
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
index a87ceec5f4e9..e6d0ec88f3b4 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
@@ -1,3 +1,9 @@
+/**
+ * cli entrypoint for the npm file structure transformer
+ * see readme.md -> "NPM Packages"
+ * see readme.md -> "Architecture"
+ */
+
 import { addPrefix, getBasePath, getScopedName, parseArgs } from "../utils.ts";
 import type {
   CommonLockFormatOut,
@@ -21,7 +27,7 @@ function getConfig(): Config {
   interface ArgNames extends ParsedArgsNames {
     commonLockNpmPath: null;
     denoDirPath: null;
-  };
+  }
 
   const unparsedArgs: UnparsedArgs<ArgNames> = {
     commonLockNpmPath: {
@@ -47,6 +53,9 @@ function getConfig(): Config {
   };
 }
 
+/**
+ * see readme.md -> "Package `tarball`"
+ */
 function makePackagePath(
   root: PathString,
   packageSpecifier: PackageSpecifier,
@@ -56,6 +65,9 @@ function makePackagePath(
   }/${packageSpecifier.version}`;
 }
 
+/**
+ * see readme.md -> "`registry.json`"
+ */
 function makeRegistryJsonPath(
   root: PathString,
   packageSpecifier: PackageSpecifier,
@@ -63,19 +75,24 @@ function makeRegistryJsonPath(
   return `${root}/${getScopedName(packageSpecifier)}/registry.json`;
 }
 
-async function unpackPackage(
+async function extractTarball(
   config: Config,
   packageSpecifier: PackageSpecifier,
   fetcherOutPath: PathString,
 ) {
   const outPath = makePackagePath(config.rootPath, packageSpecifier);
   await Deno.mkdir(outPath, { recursive: true });
+  // we need to extract the tarball, but we can't use any js libraries,
+  // so we need to use the `tar` cli
   const command = new Deno.Command("tar", {
     args: ["-C", outPath, "-xzf", fetcherOutPath, "--strip-components=1"],
   });
   await command.output();
 }
 
+/**
+ * see readme.md -> "Package `tarball`"
+ */
 async function transformFilesNpm(config: Config) {
   for await (const packageFile of config.commonLockNpm) {
     const packageSpecifier = packageFile?.meta?.packageSpecifier;
@@ -90,7 +107,7 @@ async function transformFilesNpm(config: Config) {
       const outPath = makeRegistryJsonPath(config.rootPath, packageSpecifier);
       await Deno.copyFile(inPath, outPath);
     } else {
-      await unpackPackage(config, packageSpecifier, inPath);
+      await extractTarball(config, packageSpecifier, inPath);
     }
   }
 }
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
index 43d4bc71d0da..81a12ea9b76a 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
@@ -1,3 +1,9 @@
+/**
+ * cli entrypoint for the deno lock file transformer
+ * see readme.md -> "`deno.lock`"
+ * see readme.md -> "Architecture"
+ */
+
 import { getScopedName, parseArgs } from "../utils.ts";
 import type {
   CommonLockFormatIn,
@@ -63,8 +69,11 @@ function getConfig(): Config {
   };
 }
 
+/**
+ * we need to parse a deno package specifier into a usable object
+ * see `lockfile-transformer.test.ts` for the spec
+ */
 export function parsePackageSpecifier(fullString: string): PackageSpecifier {
-  // see `lockfile-transformer.test.ts` for the spec
   const matches = fullString.match(
     /^(([^:]+):)?(@([^\/]+)\/)?([^@]+)@([^_]+)(_.*)?$/,
   );
@@ -82,12 +91,17 @@ export function parsePackageSpecifier(fullString: string): PackageSpecifier {
   };
 }
 
+/**
+ * see readme.md -> "`<version>_meta.json`"
+ */
 function makeVersionMetaJsonUrl(packageSpecifier: PackageSpecifier): UrlString {
   return `https://jsr.io/${
     getScopedName(packageSpecifier)
   }/${packageSpecifier.version}_meta.json`;
 }
-
+/**
+ * see readme.md -> "The actual package files"
+ */
 function makeNpmPackageUrl(packageSpecifier: PackageSpecifier): UrlString {
   return `https://registry.npmjs.org/${
     getScopedName(packageSpecifier)
@@ -152,9 +166,14 @@ function getRegistry(url: UrlString): string {
   return new URL(url).host;
 }
 
+/**
+ * used for edge cases for https packages
+ * see readme.md -> "Architecture"
+ */
 function transformHttpsPackageFile(p: PackageFileIn): PackageFileIn {
   const transformers: Record<string, (p: PackageFileIn) => PackageFileIn> = {
-    // special case for esm.sh, see readme.md
+    // special case for esm.sh,
+    // see readme.md -> "`esm.sh`"
     "esm.sh": function (p: PackageFileIn): PackageFileIn {
       const result = structuredClone(p);
       const url = new URL(result.url);
@@ -206,6 +225,11 @@ type TransformedLocks = {
   npm: CommonLockFormatIn;
   https: CommonLockFormatIn;
 };
+
+/**
+ * we need to construct abstract lockfiles from the `deno.lock`, decoupled from deno upstream
+ * see readme.md -> "Architecture"
+ */
 function transformAll(lockfile: DenoLock): TransformedLocks {
   return {
     jsr: makeJsrCommonLock(lockfile),
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
index ea162e35fba0..06a2021c4c73 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
@@ -1,3 +1,7 @@
+/// cli entrypoint for the vendor file structure transformer
+/// this just acts as a wrapper around the `deno_cache_di` rust crate from deno upstream
+/// see readme.md -> "Vendor Directory"
+/// see readme.md -> "Architecture"
 use std::{
     collections::HashMap,
     fs::{self, File},
@@ -56,9 +60,7 @@ fn add_common_lock_to_cache(
     Ok(())
 }
 
-fn read_common_lock(
-    common_lock_path: &PathBuf,
-) -> Result<Vec<CommonLockFormatOut>, anyhow::Error> {
+fn read_common_lock(common_lock_path: &PathBuf) -> Result<Vec<CommonLockFormatOut>, anyhow::Error> {
     let mut common_lock_jsr_file =
         File::open(common_lock_path).context("failed to open URL file map")?;
     let common_lock: Vec<CommonLockFormatOut> =
@@ -87,7 +89,8 @@ fn main() -> Result<()> {
         .unwrap();
     add_common_lock_to_cache(common_lock_jsr, base_path, &cache)?;
 
-    let common_lock_https: Vec<CommonLockFormatOut> = read_common_lock(&args.common_lock_https_path)?;
+    let common_lock_https: Vec<CommonLockFormatOut> =
+        read_common_lock(&args.common_lock_https_path)?;
     let base_path = args
         .common_lock_https_path
         .parent()
