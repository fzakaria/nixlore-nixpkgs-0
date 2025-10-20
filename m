From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/45] fetchDenoDeps: added a few additional code comments
Date: Mon, 20 Oct 2025 16:53:04 +0000
Message-ID: <453904.patch.a3a08b23127a@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/a3a08b23127a7c55e7d2b242d96caed1c1d0a444
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts   | 2 +-
 .../fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts     | 4 +++-
 .../fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts     | 1 +
 .../src/lockfile-transformer/lockfile-transformer.test.ts     | 2 +-
 .../deno/src/lockfile-transformer/lockfile-transformer.ts     | 2 ++
 5 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
index 2f995b59eb94..656b4c110206 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
@@ -18,7 +18,7 @@ export async function fetchAllHttps(
     const fixedUrlPackageFiles = packageFiles.map((p) => {
       // special case for esm.sh packages,
       // to fetch the files, we need to use the modified url with the `?target=denonext` query param
-      // however for deno do later resolve the packages properly, we need the original url
+      // however for deno to later resolve the packages properly, we need the original url
       if (p?.meta?.original_url) {
         p.url = p.meta.original_url;
       }
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
index bc57825308e3..01b0bc609c71 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
@@ -43,7 +43,7 @@ async function fetchVersionMetaJson(
 
 function makeMetaJsonContent(packageSpecifier: PackageSpecifier): MetaJson {
   if (!packageSpecifier.scope) {
-    throw `jsr package has no scope ${JSON.stringify(packageSpecifier)}`;
+    throw `scope in jsr package required but not found in ${JSON.stringify(packageSpecifier)}`;
   }
 
   return {
@@ -77,6 +77,7 @@ async function getFilesAndHashesUsingModuleGraph(
     }`;
   }
 
+  // see `readme.md`
   const importers = Object.keys(moduleGraph);
   const exported = Object.values(exports).map((v) => v.replace(/^\.\//, "/"));
   const imported: Array<string> = [];
@@ -288,6 +289,7 @@ export async function fetchAllJsr(
 
   for (const metaJson of Object.values(metaJsons)) {
     resultUnresolved.push(Promise.resolve([metaJson.packageFile]));
+    // the other files are written in fetchDefault, but we need to write the registryJsons, too
     await writeMetaJson(outPathPrefix, metaJson);
   }
 
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
index a707530ba1db..10f105836386 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
@@ -137,6 +137,7 @@ export async function fetchAllNpm(
 
   for (const registryJson of Object.values(registryJsons)) {
     resultUnresolved.push(Promise.resolve([registryJson.packageFile]));
+    // the other files are written in fetchDefault, but we need to write the registryJsons, too
     await writeRegistryJson(outPathPrefix, registryJson);
   }
 
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts
index bd3021f29bb3..e0ba404a893e 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts
@@ -20,7 +20,7 @@ export function assertEq(a: any, b: any, msg?: string) {
   throwNow();
 }
 
-Deno.test("parsePackageSpecifier", () => {
+Deno.test("test parsePackageSpecifier", () => {
   type TestCase = {
     input: string;
     expectedOutput: PackageSpecifier;
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
index df9550b8847f..ef02d402d988 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
@@ -52,6 +52,7 @@ function getConfig(): Config {
 }
 
 export function parsePackageSpecifier(fullString: string): PackageSpecifier {
+  // see `lockfile-transformer.test.ts` for the spec
   const matches = fullString.match(
     /^(([^:]+):)?(@([^\/]+)\/)?([^@]+)@([^_]+)(_.*)?$/,
   );
@@ -137,6 +138,7 @@ function getRegistry(url: UrlString): string {
 
 function transformHttpsPackageFile(p: PackageFileIn): PackageFileIn {
   const transformers: Record<string, (p: PackageFileIn) => PackageFileIn> = {
+    // special case for esm.sh, see readme.md
     "esm.sh": function (p: PackageFileIn): PackageFileIn {
       const result = structuredClone(p);
       const url = new URL(result.url);
