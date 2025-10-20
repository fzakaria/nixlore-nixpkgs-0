From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/45] fetchDenoDeps: renaming cli args for better name consistency
Date: Mon, 20 Oct 2025 16:53:08 +0000
Message-ID: <453904.patch.96b947e5a4db@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/96b947e5a4db9b6b5819087d835d143902614e7f
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/fetch-deno-deps/default.nix          | 35 ++------
 .../deno/src/fetcher/single-fod-fetcher.ts    | 83 +++++++++----------
 .../file-structure-transformer-npm.ts         | 40 +++++----
 .../lockfile-transformer.ts                   | 32 +++----
 .../src/main.rs                               | 81 +++++++++++++-----
 5 files changed, 147 insertions(+), 124 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index 06569a76425d..d07eafd99e82 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -21,10 +21,10 @@ let
       buildPhase = ''
         mkdir -p $out
         lockfile-transformer \
-          --in-path ${denoLock} \
-          --out-path-jsr $out/jsr.json \
-          --out-path-npm $out/npm.json \
-          --out-path-https $out/https.json;
+          --deno-lock-path ${denoLock} \
+          --common-lock-jsr-path $out/jsr.json \
+          --common-lock-npm-path $out/npm.json \
+          --common-lock-https-path $out/https.json;
       '';
       nativeBuildInputs = [
         fetch-deno-deps-scripts
@@ -38,8 +38,6 @@ let
   singleFodFetcher =
     {
       transformedDenoLock,
-      vendorJsonName,
-      npmJsonName,
       denoLock,
       hash,
       name,
@@ -50,12 +48,10 @@ let
       unpackPhase = "true";
       buildPhase = ''
         single-fod-fetcher \
-          --in-path-jsr ${transformedDenoLock}/jsr.json \
-          --in-path-npm ${transformedDenoLock}/npm.json \
-          --in-path-https ${transformedDenoLock}/https.json \
+          --common-lock-jsr-path ${transformedDenoLock}/jsr.json \
+          --common-lock-npm-path ${transformedDenoLock}/npm.json \
+          --common-lock-https-path ${transformedDenoLock}/https.json \
           --out-path-prefix $out \
-          --out-path-vendored ${vendorJsonName} \
-          --out-path-npm ${npmJsonName};
         cp ${denoLock} $out/deno.lock
       '';
       nativeBuildInputs = [
@@ -78,8 +74,6 @@ let
     {
       fetched,
       name,
-      vendorJsonName,
-      npmJsonName,
       denoDir,
       vendorDir,
     }:
@@ -89,11 +83,6 @@ let
       src = null;
       unpackPhase = "true";
 
-      inherit
-        npmJsonName
-        vendorJsonName
-        ;
-
       nativeBuildInputs = [
         fetch-deno-deps-scripts
         file-structure-transformer-vendor
@@ -103,8 +92,8 @@ let
         export DENO_DIR="$out/${denoDir}";
         mkdir -p $DENO_DIR
         mkdir -p $vendorDir
-        file-structure-transformer-npm --in-path "${fetched}/$npmJsonName" --cache-path $DENO_DIR
-        file-structure-transformer-vendor --cache-path $DENO_DIR --vendor-path $vendorDir --url-file-map "${fetched}/$vendorJsonName"
+        file-structure-transformer-npm --deno-dir-path $DENO_DIR --common-lock-npm-path "${fetched}/npm.json"
+        file-structure-transformer-vendor --deno-dir-path $DENO_DIR --vendor-dir-path $vendorDir --common-lock-jsr-path "${fetched}/jsr.json" --common-lock-https-path "${fetched}/https.json"
       '';
 
       meta = {
@@ -119,8 +108,6 @@ in
       denoLock,
       name ? "deno-deps",
       hash ? lib.fakeHash,
-      vendorJsonName ? "vendor.json",
-      npmJsonName ? "npm.json",
       denoDir ? ".deno",
       vendorDir ? "vendor",
     }:
@@ -132,8 +119,6 @@ in
           denoLock
           transformedDenoLock
           hash
-          vendorJsonName
-          npmJsonName
           name
           ;
       };
@@ -142,8 +127,6 @@ in
         inherit
           fetched
           name
-          vendorJsonName
-          npmJsonName
           denoDir
           vendorDir
           ;
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
index 361be936190e..fd64219be17f 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
@@ -14,26 +14,22 @@ import type {
 
 type SingleFodFetcherConfig = {
   outPathPrefix: PathString;
-  inPathJsr: PathString;
-  inPathNpm: PathString;
-  inPathHttps: PathString;
-  inJsrRegistryUrl: string;
-  outPathVendored: PathString;
-  outPathNpm: PathString;
-  commonLockfileJsr: CommonLockFormatIn;
-  commonLockfileNpm: CommonLockFormatIn;
-  commonLockfileHttps: CommonLockFormatIn;
+  commonLockJsrPath: PathString;
+  commonLockNpmPath: PathString;
+  commonLockHttpsPath: PathString;
+  jsrRegistryUrl: string;
+  commonLockJsr: CommonLockFormatIn;
+  commonLockNpm: CommonLockFormatIn;
+  commonLockHttps: CommonLockFormatIn;
 };
 
 type Config = SingleFodFetcherConfig;
 function getConfig(): Config {
   const flagsParsed = {
-    "in-path-jsr": "",
-    "in-path-npm": "",
-    "in-path-https": "",
-    "in-jsr-registry-url": "https://jsr.io",
-    "out-path-vendored": "",
-    "out-path-npm": "",
+    "common-lock-jsr-path": "",
+    "common-lock-npm-path": "",
+    "common-lock-https-path": "",
+    "jsr-registry-url": "https://jsr.io",
     "out-path-prefix": "",
   };
   const flags = Object.keys(flagsParsed).map((v) => "--" + v);
@@ -50,48 +46,44 @@ function getConfig(): Config {
     }
   });
 
-  const dec = new TextDecoder();
   return {
-    commonLockfileJsr: JSON.parse(
-      dec.decode(Deno.readFileSync(flagsParsed["in-path-jsr"])),
+    commonLockJsr: JSON.parse(
+      Deno.readTextFileSync(flagsParsed["common-lock-jsr-path"]),
     ),
-    commonLockfileNpm: JSON.parse(
-      dec.decode(Deno.readFileSync(flagsParsed["in-path-npm"])),
+    commonLockNpm: JSON.parse(
+      Deno.readTextFileSync(flagsParsed["common-lock-npm-path"]),
     ),
-    commonLockfileHttps: JSON.parse(
-      dec.decode(Deno.readFileSync(flagsParsed["in-path-https"])),
+    commonLockHttps: JSON.parse(
+      Deno.readTextFileSync(flagsParsed["common-lock-https-path"]),
     ),
-    outPathVendored: flagsParsed["out-path-vendored"],
-    outPathNpm: flagsParsed["out-path-npm"],
-    inPathJsr: flagsParsed["in-path-jsr"],
-    inPathNpm: flagsParsed["in-path-npm"],
-    inPathHttps: flagsParsed["in-path-https"],
-    inJsrRegistryUrl: flagsParsed["in-jsr-registry-url"],
+    commonLockJsrPath: flagsParsed["common-lock-jsr-path"],
+    commonLockNpmPath: flagsParsed["common-lock-npm-path"],
+    commonLockHttpsPath: flagsParsed["common-lock-https-path"],
+    jsrRegistryUrl: flagsParsed["jsr-registry-url"],
     outPathPrefix: flagsParsed["out-path-prefix"] || "",
   };
 }
 
-type Lockfiles = { vendor: CommonLockFormatIn; npm: CommonLockFormatOut };
+type Lockfiles = {
+  jsr: CommonLockFormatIn;
+  https: CommonLockFormatIn;
+  npm: CommonLockFormatOut;
+};
 async function fetchAll(config: Config): Promise<Lockfiles> {
-  const lockfilesByRegistry = {
+  const lockfilesByRegistry: Lockfiles = {
     jsr: await fetchAllJsr(
       config.outPathPrefix,
-      config.commonLockfileJsr,
-      config.inJsrRegistryUrl,
+      config.commonLockJsr,
+      config.jsrRegistryUrl,
     ),
     https: await fetchAllHttps(
       config.outPathPrefix,
-      config.commonLockfileHttps,
+      config.commonLockHttps,
     ),
-    npm: await fetchAllNpm(config.outPathPrefix, config.commonLockfileNpm),
-  };
-
-  const lockfilesByCache = {
-    vendor: lockfilesByRegistry.jsr.concat(lockfilesByRegistry.https),
-    npm: lockfilesByRegistry.npm,
+    npm: await fetchAllNpm(config.outPathPrefix, config.commonLockNpm),
   };
 
-  return lockfilesByCache;
+  return lockfilesByRegistry;
 }
 
 async function fetchAndWrite(config: Config) {
@@ -99,12 +91,17 @@ async function fetchAndWrite(config: Config) {
   const lockfiles = await fetchAll(config);
   const promises = [
     Deno.writeTextFile(
-      addPrefix(config.outPathVendored, config.outPathPrefix),
-      JSON.stringify(lockfiles.vendor, null, 2),
+      addPrefix(config.commonLockJsrPath, config.outPathPrefix),
+      JSON.stringify(lockfiles.jsr, null, 2),
+      { create: true },
+    ),
+    Deno.writeTextFile(
+      addPrefix(config.commonLockHttpsPath, config.outPathPrefix),
+      JSON.stringify(lockfiles.https, null, 2),
       { create: true },
     ),
     Deno.writeTextFile(
-      addPrefix(config.outPathNpm, config.outPathPrefix),
+      addPrefix(config.commonLockNpmPath, config.outPathPrefix),
       JSON.stringify(lockfiles.npm, null, 2),
       { create: true },
     ),
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
index 44b63fda1482..fda025defb2d 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
@@ -1,19 +1,23 @@
 import { addPrefix, getBasePath, getScopedName } from "../utils.ts";
-import type { PathString, PackageSpecifier, CommonLockFormatOut } from "../types.d.ts";
+import type {
+  CommonLockFormatOut,
+  PackageSpecifier,
+  PathString,
+} from "../types.d.ts";
 
 type FileTransformerNpmConfig = {
-  inPath: PathString;
+  commonLockNpmPath: PathString;
   inBasePath: PathString;
-  cachePath: PathString;
-  commonLockfile: CommonLockFormatOut;
+  denoDirPath: PathString;
+  commonLockNpm: CommonLockFormatOut;
   rootPath: PathString;
 };
 
 type Config = FileTransformerNpmConfig;
 function getConfig(): Config {
   const flagsParsed = {
-    "in-path": "",
-    "cache-path": "",
+    "common-lock-npm-path": "",
+    "deno-dir-path": "",
   };
   const flags = Object.keys(flagsParsed).map((v) => "--" + v);
   Deno.args.forEach((arg, index) => {
@@ -30,15 +34,13 @@ function getConfig(): Config {
   });
 
   return {
-    commonLockfile: JSON.parse(
-      new TextDecoder("utf-8").decode(
-        Deno.readFileSync(flagsParsed["in-path"]),
-      ),
+    commonLockNpm: JSON.parse(
+      Deno.readTextFileSync(flagsParsed["common-lock-npm-path"]),
     ),
-    cachePath: flagsParsed["cache-path"],
-    inPath: flagsParsed["in-path"],
-    inBasePath: getBasePath(flagsParsed["in-path"]),
-    rootPath: `${flagsParsed["cache-path"]}/npm/registry.npmjs.org`,
+    denoDirPath: flagsParsed["deno-dir-path"],
+    commonLockNpmPath: flagsParsed["common-lock-npm-path"],
+    inBasePath: getBasePath(flagsParsed["common-lock-npm-path"]),
+    rootPath: `${flagsParsed["deno-dir-path"]}/npm/registry.npmjs.org`,
   };
 }
 
@@ -46,7 +48,9 @@ function makePackagePath(
   root: PathString,
   packageSpecifier: PackageSpecifier,
 ): PathString {
-  return `${root}/${getScopedName(packageSpecifier)}/${packageSpecifier.version}`;
+  return `${root}/${
+    getScopedName(packageSpecifier)
+  }/${packageSpecifier.version}`;
 }
 
 function makeRegistryJsonPath(
@@ -70,10 +74,12 @@ async function unpackPackage(
 }
 
 async function transformFilesNpm(config: Config) {
-  for await (const packageFile of config.commonLockfile) {
+  for await (const packageFile of config.commonLockNpm) {
     const packageSpecifier = packageFile?.meta?.packageSpecifier;
     if (!packageSpecifier) {
-      throw `packageSpecifier required but not found in ${JSON.stringify(packageFile)}`;
+      throw `packageSpecifier required but not found in ${
+        JSON.stringify(packageFile)
+      }`;
     }
 
     const inPath = addPrefix(packageFile.outPath, config.inBasePath);
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
index ef02d402d988..358ee9a37a12 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
@@ -9,20 +9,20 @@ import type {
 } from "../types.d.ts";
 
 type LockfileTransformerConfig = {
-  inPath: PathString;
-  outPathJsr: PathString;
-  outPathNpm: PathString;
-  outPathHttps: PathString;
+  denoLockPath: PathString;
+  commonLockJsrPath: PathString;
+  commonLockNpmPath: PathString;
+  commonLockHttpsPath: PathString;
   lockfile: DenoLock;
 };
 
 type Config = LockfileTransformerConfig;
 function getConfig(): Config {
   const flagsParsed = {
-    "in-path": "",
-    "out-path-jsr": "",
-    "out-path-npm": "",
-    "out-path-https": "",
+    "deno-lock-path": "",
+    "common-lock-jsr-path": "",
+    "common-lock-npm-path": "",
+    "common-lock-https-path": "",
   };
   const flags = Object.keys(flagsParsed).map((v) => "--" + v);
   Deno.args.forEach((arg, index) => {
@@ -41,13 +41,13 @@ function getConfig(): Config {
   return {
     lockfile: JSON.parse(
       new TextDecoder("utf-8").decode(
-        Deno.readFileSync(flagsParsed["in-path"]),
+        Deno.readFileSync(flagsParsed["deno-lock-path"]),
       ),
     ),
-    outPathJsr: flagsParsed["out-path-jsr"],
-    outPathNpm: flagsParsed["out-path-npm"],
-    outPathHttps: flagsParsed["out-path-https"],
-    inPath: flagsParsed["in-path"],
+    commonLockJsrPath:   flagsParsed["common-lock-jsr-path"],
+    commonLockNpmPath:   flagsParsed["common-lock-npm-path"],
+    commonLockHttpsPath: flagsParsed["common-lock-https-path"],
+    denoLockPath: flagsParsed["deno-lock-path"],
   };
 }
 
@@ -237,9 +237,9 @@ async function main() {
   checkVersion(config.lockfile);
   const transformedLocks = transformAll(config.lockfile);
   await writeAll(
-    config.outPathJsr,
-    config.outPathNpm,
-    config.outPathHttps,
+    config.commonLockJsrPath,
+    config.commonLockNpmPath,
+    config.commonLockHttpsPath,
     transformedLocks,
   );
 }
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
index 2ed408860153..b69f1d29e459 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
@@ -1,7 +1,7 @@
 use std::{
     collections::HashMap,
     fs::{self, File},
-    path::PathBuf,
+    path::{Path, PathBuf},
     rc::Rc,
 };
 
@@ -14,7 +14,7 @@ use url::Url;
 
 #[derive(Debug, Deserialize)]
 #[serde(rename_all(deserialize = "camelCase"))]
-struct UrlFile {
+struct CommonLockFormatOut {
     url: String,
     out_path: PathBuf,
     headers: Option<HashMap<String, String>>,
@@ -27,40 +27,77 @@ struct UrlFile {
 #[command(version, about)]
 struct Args {
     #[arg(short, long)]
-    url_file_map: PathBuf,
+    common_lock_jsr_path: PathBuf,
     #[arg(short, long)]
-    cache_path: PathBuf,
+    common_lock_https_path: PathBuf,
     #[arg(short, long)]
-    vendor_path: PathBuf,
+    deno_dir_path: PathBuf,
+    #[arg(short, long)]
+    vendor_dir_path: PathBuf,
+    #[arg(short, long)]
+    jsr_registry_url: String,
+}
+
+fn add_common_lock_to_cache(
+    common_lock: Vec<CommonLockFormatOut>,
+    base_path: &Path,
+    cache: &LocalHttpCache<RealSys>,
+) -> Result<(), anyhow::Error> {
+    for package_file in common_lock {
+        let content = fs::read(base_path.join(&package_file.out_path))
+            .with_context(|| format!("failed to read file {}", package_file.out_path.display()))?;
+        let url = Url::parse(&package_file.url)
+            .with_context(|| format!("failed to parse URL {}", package_file.url))?;
+
+        cache
+            .set(&url, package_file.headers.unwrap_or_default(), &content)
+            .with_context(|| format!("failed to set URL {} in local cache", package_file.url))?;
+    }
+    Ok(())
+}
+
+fn read_common_lock(
+    common_lock_path: &PathBuf,
+) -> Result<Vec<CommonLockFormatOut>, anyhow::Error> {
+    let mut common_lock_jsr_file =
+        File::open(common_lock_path).context("failed to open URL file map")?;
+    let common_lock: Vec<CommonLockFormatOut> =
+        serde_json::from_reader(&mut common_lock_jsr_file).context("failed to parse URL map")?;
+    Ok(common_lock)
 }
 
 fn main() -> Result<()> {
     let args = Args::parse();
 
-    let mut url_file = File::open(args.url_file_map.clone()).context("failed to open URL file map")?;
-    let files: Vec<UrlFile> =
-        serde_json::from_reader(&mut url_file).context("failed to parse URL map")?;
-
     let sys = RealSys;
-    let global_cache = Rc::new(GlobalHttpCache::new(sys, args.cache_path));
+    let global_cache = Rc::new(GlobalHttpCache::new(sys, args.deno_dir_path));
+    let jsr_registry_url = if args.jsr_registry_url.is_empty() {
+        "https://jsr.io/"
+    } else {
+        &args.jsr_registry_url
+    };
     let cache = LocalHttpCache::new(
-        args.vendor_path,
+        args.vendor_dir_path,
         global_cache.clone(),
         GlobalToLocalCopy::Allow,
-        Url::parse("https://jsr.io/").unwrap(),
+        Url::parse(jsr_registry_url).unwrap(),
     );
 
-    let base_path = args.url_file_map.parent().context("oh no").unwrap();
-    for file in files {
-        let content = fs::read(base_path.join(&file.out_path))
-            .with_context(|| format!("failed to read file {}", file.out_path.display()))?;
-        let url =
-            Url::parse(&file.url).with_context(|| format!("failed to parse URL {}", file.url))?;
+    let common_lock_jsr: Vec<CommonLockFormatOut> = read_common_lock(&args.common_lock_jsr_path)?;
+    let base_path = args
+        .common_lock_jsr_path
+        .parent()
+        .context("failed to get base path for common_lock_jsr_path")
+        .unwrap();
+    add_common_lock_to_cache(common_lock_jsr, base_path, &cache)?;
 
-        cache
-            .set(&url, file.headers.unwrap_or_default(), &content)
-            .with_context(|| format!("failed to set URL {} in local cache", file.url))?;
-    }
+    let common_lock_https: Vec<CommonLockFormatOut> = read_common_lock(&args.common_lock_https_path)?;
+    let base_path = args
+        .common_lock_https_path
+        .parent()
+        .context("failed to get base path for common_lock_https_path")
+        .unwrap();
+    add_common_lock_to_cache(common_lock_https, base_path, &cache)?;
 
     Ok(())
 }
