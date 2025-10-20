From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/45] fetchDenoDeps: fixes
Date: Mon, 20 Oct 2025 16:53:13 +0000
Message-ID: <453904.patch.3a9b0f3c2bb9@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/3a9b0f3c2bb9b5c83ff7ff2a5c15d36bddb1da26
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/fetch-deno-deps/default.nix             | 16 +++++++++++-----
 .../deno/src/fetcher/single-fod-fetcher.ts       |  8 ++++----
 .../fetch-deno-deps/scripts/deno/src/utils.ts    |  4 ++++
 .../src/main.rs                                  |  8 ++------
 .../fetchDenoDeps-e2e-tests/default.nix          |  6 +++---
 .../src/fetcher.test.ts                          | 12 ++++++------
 6 files changed, 30 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index d07eafd99e82..04861c8339a9 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -51,7 +51,7 @@ let
           --common-lock-jsr-path ${transformedDenoLock}/jsr.json \
           --common-lock-npm-path ${transformedDenoLock}/npm.json \
           --common-lock-https-path ${transformedDenoLock}/https.json \
-          --out-path-prefix $out \
+          --out-path-prefix $out;
         cp ${denoLock} $out/deno.lock
       '';
       nativeBuildInputs = [
@@ -90,10 +90,16 @@ let
       buildPhase = ''
         export vendorDir="$out/${vendorDir}";
         export DENO_DIR="$out/${denoDir}";
-        mkdir -p $DENO_DIR
-        mkdir -p $vendorDir
-        file-structure-transformer-npm --deno-dir-path $DENO_DIR --common-lock-npm-path "${fetched}/npm.json"
-        file-structure-transformer-vendor --deno-dir-path $DENO_DIR --vendor-dir-path $vendorDir --common-lock-jsr-path "${fetched}/jsr.json" --common-lock-https-path "${fetched}/https.json"
+        mkdir -p $DENO_DIR;
+        mkdir -p $vendorDir;
+        file-structure-transformer-npm \
+          --deno-dir-path $DENO_DIR \
+          --common-lock-npm-path "${fetched}/npm.json";
+        file-structure-transformer-vendor \
+          --deno-dir-path $DENO_DIR \
+          --vendor-dir-path $vendorDir \
+          --common-lock-jsr-path "${fetched}/jsr.json" \
+          --common-lock-https-path "${fetched}/https.json";
       '';
 
       meta = {
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
index fd64219be17f..ccbae18ddaf5 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
@@ -4,7 +4,7 @@
 
 import { fetchAllJsr } from "./fetch-jsr.ts";
 import { fetchAllNpm } from "./fetch-npm.ts";
-import { addPrefix } from "../utils.ts";
+import { addPrefix, getFileName } from "../utils.ts";
 import { fetchAllHttps } from "./fetch-https.ts";
 import type {
   CommonLockFormatIn,
@@ -91,17 +91,17 @@ async function fetchAndWrite(config: Config) {
   const lockfiles = await fetchAll(config);
   const promises = [
     Deno.writeTextFile(
-      addPrefix(config.commonLockJsrPath, config.outPathPrefix),
+      addPrefix(getFileName(config.commonLockJsrPath), config.outPathPrefix),
       JSON.stringify(lockfiles.jsr, null, 2),
       { create: true },
     ),
     Deno.writeTextFile(
-      addPrefix(config.commonLockHttpsPath, config.outPathPrefix),
+      addPrefix(getFileName(config.commonLockHttpsPath), config.outPathPrefix),
       JSON.stringify(lockfiles.https, null, 2),
       { create: true },
     ),
     Deno.writeTextFile(
-      addPrefix(config.commonLockNpmPath, config.outPathPrefix),
+      addPrefix(getFileName(config.commonLockNpmPath), config.outPathPrefix),
       JSON.stringify(lockfiles.npm, null, 2),
       { create: true },
     ),
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
index 0612b2fe5001..17a158391ee4 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
@@ -45,6 +45,10 @@ export function getBasePath(path: PathString): PathString {
   return path.split("/").slice(0, -1).join("/");
 }
 
+export function getFileName(path: PathString): PathString {
+  return path.split("/").slice(-1).join("/");
+}
+
 export function normalizeUnixPath(path: PathString): PathString {
   const segments = path.split("/");
   const stack = [];
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
index b69f1d29e459..ea162e35fba0 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/src/main.rs
@@ -34,7 +34,7 @@ struct Args {
     deno_dir_path: PathBuf,
     #[arg(short, long)]
     vendor_dir_path: PathBuf,
-    #[arg(short, long)]
+    #[arg(short, long, default_value_t=String::from("https://jsr.io/"))]
     jsr_registry_url: String,
 }
 
@@ -71,11 +71,7 @@ fn main() -> Result<()> {
 
     let sys = RealSys;
     let global_cache = Rc::new(GlobalHttpCache::new(sys, args.deno_dir_path));
-    let jsr_registry_url = if args.jsr_registry_url.is_empty() {
-        "https://jsr.io/"
-    } else {
-        &args.jsr_registry_url
-    };
+    let jsr_registry_url = &args.jsr_registry_url;
     let cache = LocalHttpCache::new(
         args.vendor_dir_path,
         global_cache.clone(),
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
index 7a0dfa8761eb..920c6bd39119 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
@@ -4,17 +4,17 @@
     just-jsr-linux = fetchDenoDeps {
       name = "test-deno-fetch";
       denoLock = ./just-jsr/deno.lock;
-      hash = "sha256-yjZ7XCjmjAiCL00XrbwRS6UDTNk72kz9uvv5eborq1I=";
+      hash = "sha256-e3PiKCDZo6b+4BsS087cvKwxpSDu2RD5fkhxOLt89uE=";
     };
     with-https-linux = fetchDenoDeps {
       name = "test-deno-fetch";
       denoLock = ./with-https/deno.lock;
-      hash = "sha256-Ktjoqz1c7FzhXbez2xtqX6hjFnvAFtXu7YxaSRGtTFs=";
+      hash = "sha256-vhM+WIH28FA+W3wW496UZ+vxWkOK7c9Xlk9t8fMAXco=";
     };
     with-https-and-npm-linux = fetchDenoDeps {
       name = "test-deno-fetch";
       denoLock = ./with-https-and-npm/deno.lock;
-      hash = "sha256-VmwJbCXY8du2zkIQCySxwxMBitOuWQO8HQPRXVUiDLg=";
+      hash = "sha256-AeGnHTQHIiK8DbITmUPMqRpfyrEplSYfgrgvXQqRCXg=";
     };
   };
 }
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
index c2e85613b2bb..9863daa6b9d9 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
@@ -115,9 +115,9 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
   const actualDomain = `http://${serverConfig.host}:${serverConfig.port}`;
 
   const vars: Vars = {
-    "in-path-jsr": "./jsr.json",
-    "in-path-npm": "./npm.json",
-    "in-path-https": "./https.json",
+    "common-lock-jsr-path": "./jsr.json",
+    "common-lock-npm-path": "./npm.json",
+    "common-lock-https-path": "./https.json",
     "in-jsr-registry-url": actualDomain,
     "out-path-prefix": "./out",
   };
@@ -177,17 +177,17 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
       files: {
         expected: [
           {
-            path: `${vars["out-path-prefix"]}/jsr.json}`,
+            path: `${vars["out-path-prefix"]}/jsr.json`,
             isReal: false,
             content: JSON.stringify(JSON.parse(outJsrJsonContent), null, 2),
           },
           {
-            path: `${vars["out-path-prefix"]}/npm.json}`,
+            path: `${vars["out-path-prefix"]}/npm.json`,
             isReal: false,
             content: JSON.stringify(JSON.parse(outNpmJsonContent), null, 2),
           },
           {
-            path: `${vars["out-path-prefix"]}/https.json}`,
+            path: `${vars["out-path-prefix"]}/https.json`,
             isReal: false,
             content: JSON.stringify(
               JSON.parse(outHttpsJsonContent),
