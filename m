From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/45] fetchDenoDeps: add failing integration tests for integrity check during fetching
Date: Mon, 20 Oct 2025 16:53:26 +0000
Message-ID: <453904.patch.1a2e32471656@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/1a2e3247165635103e646ff62c4b2e3e08011f76
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/fetcher.test.ts                       | 136 +++++++++++++++++-
 .../src/utils.ts                              |  24 ++--
 2 files changed, 146 insertions(+), 14 deletions(-)

diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
index 47280504bdf1..a7384048553d 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
@@ -10,6 +10,7 @@ type FetcherFixture = {
   outHttpsJsonContent: string;
   outNpmJsonContent: string;
   outFetchedFilesFS: VirtualFS;
+  outExitCode?: number;
   outStdout?: string;
   outStderr?: string;
 };
@@ -120,13 +121,16 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
     commonLockHttpsPath: null;
     jsrRegistryUrl: null;
     outPathPrefix: null;
-  }
+  };
   const vars: Vars<VarNames> = {
-    commonLockJsrPath: {value:"./jsr.json",flag:"--common-lock-jsr-path"},
-    commonLockNpmPath: {value:"./npm.json",flag:"--common-lock-npm-path"},
-    commonLockHttpsPath: {value:"./https.json",flag:"--common-lock-https-path"},
-    jsrRegistryUrl: {value:actualDomain,flag:"--jsr-registry-url"},
-    outPathPrefix: {value:"./out",flag:"--out-path-prefix"},
+    commonLockJsrPath: { value: "./jsr.json", flag: "--common-lock-jsr-path" },
+    commonLockNpmPath: { value: "./npm.json", flag: "--common-lock-npm-path" },
+    commonLockHttpsPath: {
+      value: "./https.json",
+      flag: "--common-lock-https-path",
+    },
+    jsrRegistryUrl: { value: actualDomain, flag: "--jsr-registry-url" },
+    outPathPrefix: { value: "./out", flag: "--out-path-prefix" },
   };
 
   checkOutFetchedFilesFs(f);
@@ -138,6 +142,7 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
     outJsrJsonContent,
     outHttpsJsonContent,
     outNpmJsonContent,
+    outExitCode,
     outStdout,
     outStderr,
   } = replacePlaceholder(f, actualDomain);
@@ -212,6 +217,7 @@ function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
       console: {
         expected: {
           stderr: outStderr || "",
+          code: outExitCode,
         },
       },
     },
@@ -278,6 +284,36 @@ const fetcherTests: Array<Test> = [
     }),
   },
 
+  {
+    name: "https_integrity_fail",
+    ...fixtureFrom({
+      inJsrJsonContent: `[]`,
+      inNpmJsonContent: `[]`,
+      inHttpsJsonContent: `[
+{
+  "url": "${PLACEHOLDER}/file1",
+  "hash": {
+    "string": "ababab",
+    "algorithm": "sha256",
+    "encoding": "hex"
+  },
+  "meta": {
+    "registry": "${PLACEHOLDER}"
+  }
+}
+]`,
+      inServerFS: { "file1": "file1_content" },
+      outJsrJsonContent: `[]`,
+      outHttpsJsonContent: `[]`,
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {},
+      outStderr:
+        `error: Uncaught (in promise) "integrity check failed during fetch to http://127.0.0.1:8080/file1: 72ccb3d992389b04ac8d1a0b341d673b9ccd9c8b158e38541209cc1d7c65372e !== ababab"
+`,
+      outExitCode: 1,
+    }),
+  },
+
   {
     name: "https_original_url_override",
     ...fixtureFrom({
@@ -498,6 +534,44 @@ const fetcherTests: Array<Test> = [
     }),
   },
 
+  {
+    name: "npm_integrity_fail",
+    ...fixtureFrom({
+      inJsrJsonContent: `[]`,
+      inNpmJsonContent: `[
+  {
+    "url": "${PLACEHOLDER}/file1",
+    "hash": {
+      "string": "ababab",
+      "algorithm": "sha512",
+      "encoding": "base64"
+    },
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope1/package1@version1",
+        "registry": "npm",
+        "scope": "scope1",
+        "name": "package1",
+        "version": "version1",
+        "suffix": null
+      }
+    }
+  }
+]`,
+      inHttpsJsonContent: `[]`,
+      inServerFS: { "file1": "file1_content" },
+      outJsrJsonContent: `[]`,
+      outHttpsJsonContent: `[]`,
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {},
+      outStderr:
+        `error: Uncaught (in promise) "integrity check failed during fetch to http://127.0.0.1:8080/file1: JkkFrF7y7ChySIW5kkn6Jo7pa2V7Scn1SXka3ml2TipegmR8WCZ2MNvqfglYBa9O4KLpaLVjKXDds6NPgfdAkA== !== ababab"
+`,
+      outExitCode: 1,
+    }),
+  },
+
   {
     name: "npm_same_name_different_version",
     ...fixtureFrom({
@@ -788,6 +862,56 @@ const fetcherTests: Array<Test> = [
     }),
   },
 
+  {
+    name: "jsr_integrity_fail",
+    ...fixtureFrom({
+      inJsrJsonContent: `[
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
+    "hash": {
+      "string": "ababab",
+      "algorithm": "sha256",
+      "encoding": "hex"
+    },
+    "meta": {
+      "registry": "jsr",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    }
+  }
+]`,
+      inNpmJsonContent: `[]`,
+      inHttpsJsonContent: `[]`,
+      inServerFS: {
+        "@scope/package/version1_meta.json": `{
+  "manifest": {
+    "/file2": { "size": 1, "checksum": "16c4c6c767910c2eca896281f1d56f2b62fc42b073004b469a2c1d8e4f9e5722" }
+  },
+  "moduleGraph1": {
+    "/file2": {}
+  },
+  "exports": {
+    ".": "./file2"
+  }
+}`,
+      },
+      outJsrJsonContent: `[]`,
+      outHttpsJsonContent: `[]`,
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {},
+      outStderr:
+        `error: Uncaught (in promise) "integrity check failed during fetch to http://127.0.0.1:8080/@scope/package/version1_meta.json: 7463bfae478fd913b87543c65ba4948bc8f66684b3bb1a68b8fe3eb26be37941 !== ababab"
+`,
+      outExitCode: 1,
+    }),
+  },
+
   {
     name: "jsr_same_name_different_version",
     ...fixtureFrom({
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
index 8d5826abeeda..909c29099cda 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
@@ -131,10 +131,14 @@ export function assertEq(a: any, b: any, msg?: string) {
   ===
 "${bString}"
 `;
-    throw new Error(_msg + (msg || ""));
+    throw new Error((msg || "") + _msg);
   }
 }
 
+function removeAnsiEscapeSequences(s?:string): string|undefined {
+  return s?.replaceAll(/[\u001b\u009b][[()#;?]*(?:[0-9]{1,4}(?:;[0-9]{0,4})*)?[0-9A-ORZcf-nqry=><]/g, "")
+}
+
 async function runTest(
   f: Fixture,
   setupFn?: SetupFn,
@@ -161,28 +165,32 @@ async function runTest(
       code: Number(code),
     };
 
-    console.log(f.outputs.console.actual!.stderr);
-    console.log(f.outputs.console.actual!.stdout);
-
     if (f.outputs.console.expected.stderr !== undefined) {
       assertEq(
-        f.outputs.console.actual.stderr,
-        f.outputs.console.expected.stderr,
+        removeAnsiEscapeSequences(f.outputs.console.actual.stderr),
+        removeAnsiEscapeSequences(f.outputs.console.expected.stderr),
+        "while comparing stderr: ",
       );
     }
     if (f.outputs.console.expected.stdout !== undefined) {
       assertEq(
-        f.outputs.console.actual.stdout,
-        f.outputs.console.expected.stdout,
+        removeAnsiEscapeSequences(f.outputs.console.actual.stdout),
+        removeAnsiEscapeSequences(f.outputs.console.expected.stdout),
+        "while comparing stdout: ",
       );
     }
     if (f.outputs.console.expected.code !== undefined) {
       assertEq(
         f.outputs.console.actual.code,
         f.outputs.console.expected.code,
+        "while comparing exit code: ",
       );
     }
 
+    if (f.outputs.console.actual.code !== 0) {
+      return
+    }
+
     f.outputs.files.actual = await Promise.all(
       f.outputs.files.expected.map(async (f) => await fsToVirtualFile(f.path)),
     );
