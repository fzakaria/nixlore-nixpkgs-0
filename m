From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/45] fetchDenoDeps: refactor cli arg parsing
Date: Mon, 20 Oct 2025 16:53:16 +0000
Message-ID: <453904.patch.1a0a989c7762@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/1a0a989c77625853e890a210945f17efd9062ae3
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/src/fetcher/single-fod-fetcher.ts    | 68 +++++++++++--------
 .../file-structure-transformer-npm.ts         | 44 ++++++------
 .../lockfile-transformer.ts                   | 56 ++++++++-------
 .../scripts/deno/src/types.d.ts               | 34 +++++++---
 .../fetch-deno-deps/scripts/deno/src/utils.ts | 41 ++++++++++-
 5 files changed, 160 insertions(+), 83 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
index ccbae18ddaf5..4f2a637092a3 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
@@ -4,12 +4,14 @@
 
 import { fetchAllJsr } from "./fetch-jsr.ts";
 import { fetchAllNpm } from "./fetch-npm.ts";
-import { addPrefix, getFileName } from "../utils.ts";
+import { addPrefix, getFileName, parseArgs } from "../utils.ts";
 import { fetchAllHttps } from "./fetch-https.ts";
 import type {
   CommonLockFormatIn,
   CommonLockFormatOut,
+  ParsedArgs,
   PathString,
+  UnparsedArgs,
 } from "../types.d.ts";
 
 type SingleFodFetcherConfig = {
@@ -25,42 +27,54 @@ type SingleFodFetcherConfig = {
 
 type Config = SingleFodFetcherConfig;
 function getConfig(): Config {
-  const flagsParsed = {
-    "common-lock-jsr-path": "",
-    "common-lock-npm-path": "",
-    "common-lock-https-path": "",
-    "jsr-registry-url": "https://jsr.io",
-    "out-path-prefix": "",
+  type ArgNames = {
+    commonLockJsrPath: null;
+    commonLockNpmPath: null;
+    commonLockHttpsPath: null;
+    jsrRegistryUrl: null;
+    outPathPrefix: null;
   };
-  const flags = Object.keys(flagsParsed).map((v) => "--" + v);
-  Deno.args.forEach((arg, index) => {
-    if (flags.includes(arg) && Deno.args.length > index + 1) {
-      flagsParsed[arg.replace(/^--/g, "") as keyof typeof flagsParsed] =
-        Deno.args[index + 1];
-    }
-  });
 
-  Object.entries(flagsParsed).forEach(([key, value]) => {
-    if (value === "") {
-      throw `--${key} flag not set but required`;
-    }
-  });
+  const unparsedArgs: UnparsedArgs<ArgNames> = {
+    commonLockJsrPath: {
+      flag: "--common-lock-jsr-path",
+      defaultValue: "",
+    },
+    commonLockNpmPath: {
+      flag: "--common-lock-npm-path",
+      defaultValue: "",
+    },
+    commonLockHttpsPath: {
+      flag: "--common-lock-https-path",
+      defaultValue: "",
+    },
+    jsrRegistryUrl: {
+      flag: "--jsr-registry-url",
+      defaultValue: "https://jsr.io",
+    },
+    outPathPrefix: {
+      flag: "--out-path-prefix",
+      defaultValue: "",
+    },
+  };
+
+  const parsedArgs: ParsedArgs<ArgNames> = parseArgs(unparsedArgs, Deno.args);
 
   return {
     commonLockJsr: JSON.parse(
-      Deno.readTextFileSync(flagsParsed["common-lock-jsr-path"]),
+      Deno.readTextFileSync(parsedArgs.commonLockJsrPath.value),
     ),
     commonLockNpm: JSON.parse(
-      Deno.readTextFileSync(flagsParsed["common-lock-npm-path"]),
+      Deno.readTextFileSync(parsedArgs.commonLockNpmPath.value),
     ),
     commonLockHttps: JSON.parse(
-      Deno.readTextFileSync(flagsParsed["common-lock-https-path"]),
+      Deno.readTextFileSync(parsedArgs.commonLockHttpsPath.value),
     ),
-    commonLockJsrPath: flagsParsed["common-lock-jsr-path"],
-    commonLockNpmPath: flagsParsed["common-lock-npm-path"],
-    commonLockHttpsPath: flagsParsed["common-lock-https-path"],
-    jsrRegistryUrl: flagsParsed["jsr-registry-url"],
-    outPathPrefix: flagsParsed["out-path-prefix"] || "",
+    commonLockJsrPath: parsedArgs.commonLockJsrPath.value,
+    commonLockNpmPath: parsedArgs.commonLockNpmPath.value,
+    commonLockHttpsPath: parsedArgs.commonLockHttpsPath.value,
+    jsrRegistryUrl: parsedArgs.jsrRegistryUrl.value,
+    outPathPrefix: parsedArgs.outPathPrefix.value,
   };
 }
 
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
index fda025defb2d..da6519c45425 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-structure-transformer/file-structure-transformer-npm.ts
@@ -1,8 +1,10 @@
-import { addPrefix, getBasePath, getScopedName } from "../utils.ts";
+import { addPrefix, getBasePath, getScopedName, parseArgs } from "../utils.ts";
 import type {
   CommonLockFormatOut,
   PackageSpecifier,
+  ParsedArgs,
   PathString,
+  UnparsedArgs,
 } from "../types.d.ts";
 
 type FileTransformerNpmConfig = {
@@ -15,32 +17,32 @@ type FileTransformerNpmConfig = {
 
 type Config = FileTransformerNpmConfig;
 function getConfig(): Config {
-  const flagsParsed = {
-    "common-lock-npm-path": "",
-    "deno-dir-path": "",
+  type ArgNames = {
+    commonLockNpmPath: null;
+    denoDirPath: null;
   };
-  const flags = Object.keys(flagsParsed).map((v) => "--" + v);
-  Deno.args.forEach((arg, index) => {
-    if (flags.includes(arg) && Deno.args.length > index + 1) {
-      flagsParsed[arg.replace(/^--/g, "") as keyof typeof flagsParsed] =
-        Deno.args[index + 1];
-    }
-  });
 
-  Object.entries(flagsParsed).forEach(([key, value]) => {
-    if (value === "") {
-      throw `--${key} flag not set but required`;
-    }
-  });
+  const unparsedArgs: UnparsedArgs<ArgNames> = {
+    commonLockNpmPath: {
+      flag: "--common-lock-npm-path",
+      defaultValue: "",
+    },
+    denoDirPath: {
+      flag: "--deno-dir-path",
+      defaultValue: "",
+    },
+  };
+
+  const parsedArgs: ParsedArgs<ArgNames> = parseArgs(unparsedArgs, Deno.args);
 
   return {
     commonLockNpm: JSON.parse(
-      Deno.readTextFileSync(flagsParsed["common-lock-npm-path"]),
+      Deno.readTextFileSync(parsedArgs.commonLockNpmPath.value),
     ),
-    denoDirPath: flagsParsed["deno-dir-path"],
-    commonLockNpmPath: flagsParsed["common-lock-npm-path"],
-    inBasePath: getBasePath(flagsParsed["common-lock-npm-path"]),
-    rootPath: `${flagsParsed["deno-dir-path"]}/npm/registry.npmjs.org`,
+    denoDirPath: parsedArgs.denoDirPath.value,
+    commonLockNpmPath: parsedArgs.commonLockNpmPath.value,
+    inBasePath: getBasePath(parsedArgs.commonLockNpmPath.value),
+    rootPath: `${parsedArgs.denoDirPath.value}/npm/registry.npmjs.org`,
   };
 }
 
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
index 358ee9a37a12..1ab6638609c9 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
@@ -1,10 +1,12 @@
-import { getScopedName } from "../utils.ts";
+import { getScopedName, parseArgs } from "../utils.ts";
 import type {
   CommonLockFormatIn,
   DenoLock,
   PackageFileIn,
   PackageSpecifier,
+  ParsedArgs,
   PathString,
+  UnparsedArgs,
   UrlString,
 } from "../types.d.ts";
 
@@ -18,36 +20,44 @@ type LockfileTransformerConfig = {
 
 type Config = LockfileTransformerConfig;
 function getConfig(): Config {
-  const flagsParsed = {
-    "deno-lock-path": "",
-    "common-lock-jsr-path": "",
-    "common-lock-npm-path": "",
-    "common-lock-https-path": "",
+  type ArgNames = {
+    denoLockPath: null;
+    commonLockJsrPath: null;
+    commonLockHttpsPath: null;
+    commonLockNpmPath: null;
   };
-  const flags = Object.keys(flagsParsed).map((v) => "--" + v);
-  Deno.args.forEach((arg, index) => {
-    if (flags.includes(arg) && Deno.args.length > index + 1) {
-      flagsParsed[arg.replace(/^--/g, "") as keyof typeof flagsParsed] =
-        Deno.args[index + 1];
-    }
-  });
 
-  Object.entries(flagsParsed).forEach(([key, value]) => {
-    if (value === "") {
-      throw `--${key} flag not set but required`;
-    }
-  });
+  const unparsedArgs: UnparsedArgs<ArgNames> = {
+    denoLockPath: {
+      flag: "--deno-lock-path",
+      defaultValue: "",
+    },
+    commonLockJsrPath: {
+      flag: "--common-lock-jsr-path",
+      defaultValue: "",
+    },
+    commonLockHttpsPath: {
+      flag: "--common-lock-https-path",
+      defaultValue: "",
+    },
+    commonLockNpmPath: {
+      flag: "--common-lock-npm-path",
+      defaultValue: "",
+    },
+  };
+
+  const parsedArgs: ParsedArgs<ArgNames> = parseArgs(unparsedArgs, Deno.args);
 
   return {
     lockfile: JSON.parse(
       new TextDecoder("utf-8").decode(
-        Deno.readFileSync(flagsParsed["deno-lock-path"]),
+        Deno.readFileSync(parsedArgs.denoLockPath.value),
       ),
     ),
-    commonLockJsrPath:   flagsParsed["common-lock-jsr-path"],
-    commonLockNpmPath:   flagsParsed["common-lock-npm-path"],
-    commonLockHttpsPath: flagsParsed["common-lock-https-path"],
-    denoLockPath: flagsParsed["deno-lock-path"],
+    commonLockJsrPath: parsedArgs.commonLockJsrPath.value,
+    commonLockNpmPath: parsedArgs.commonLockNpmPath.value,
+    commonLockHttpsPath: parsedArgs.commonLockHttpsPath.value,
+    denoLockPath: parsedArgs.denoLockPath.value,
   };
 }
 
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
index c842e4d6db1b..29eef84c25da 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
@@ -35,17 +35,20 @@ type CommonLockFormatIn = Array<PackageFileIn>;
 
 type Dependency =
   | {
-      type: "static";
-      kind: "importType" | "import" | "export";
-      specifier: PathString | PackageSpecifierString;
-      specifierRange: Array<Array<number>>;
-      importAttributes: any;
-    }
+    type: "static";
+    kind: "importType" | "import" | "export";
+    specifier: PathString | PackageSpecifierString;
+    specifierRange: Array<Array<number>>;
+    importAttributes: any;
+  }
   | {
-      type: "dynamic";
-      argument: PathString | PackageSpecifierString | Array<{type:string, value:any}>;
-      argumentRange: Array<Array<number>>;
-    };
+    type: "dynamic";
+    argument:
+      | PathString
+      | PackageSpecifierString
+      | Array<{ type: string; value: any }>;
+    argumentRange: Array<Array<number>>;
+  };
 
 // Rough type modelling of the jsr `<version>_meta.json` file
 type VersionMetaJson = {
@@ -123,3 +126,14 @@ type DenoLock = {
     dependencies: Array<RegistryPackageSpecifierString>;
   };
 };
+
+// ==============
+
+type UnparsedArgs<T> = {
+  [key in keyof T]: UnparsedArg;
+};
+type ParsedArgs<T> = {
+  [key in keyof T]: ParsedArg;
+};
+type UnparsedArg = Omit<ParsedArg, "value">;
+type ParsedArg = { flag: string; defaultValue: string; value: string };
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
index 17a158391ee4..e86eb8d67ea9 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
@@ -1,4 +1,9 @@
-import { PackageSpecifier, PathString } from "./types.d.ts";
+import {
+  PackageSpecifier,
+  ParsedArgs,
+  PathString,
+  UnparsedArgs,
+} from "./types.d.ts";
 
 export function addPrefix(p: PathString, prefix: PathString): PathString {
   return prefix !== "" ? prefix + "/" + p : p;
@@ -32,7 +37,9 @@ export function getScopedNameVersion(
 export function getRegistryScopedNameVersion(
   packageSpecifier: PackageSpecifier,
 ): string {
-  const withRegistry = `${packageSpecifier.registry}:${getScopedNameVersion(packageSpecifier)}`;
+  const withRegistry = `${packageSpecifier.registry}:${
+    getScopedNameVersion(packageSpecifier)
+  }`;
   const withoutRegistry = getScopedNameVersion(packageSpecifier);
   return packageSpecifier.registry != null ? withRegistry : withoutRegistry;
 }
@@ -69,3 +76,33 @@ export function normalizeUnixPath(path: PathString): PathString {
   const isAbsolute = path.startsWith("/");
   return (isAbsolute ? "/" : "") + stack.join("/");
 }
+
+function findFlag(flag: string, parsedArgs: UnparsedArgs): string | undefined {
+  return Object.keys(parsedArgs).find((name) => parsedArgs[name].flag === flag);
+}
+
+export function parseArgs(
+  unparsedArgs: UnparsedArgs,
+  denoArgs: string[],
+): ParsedArgs {
+  const result: ParsedArgs = structuredClone(unparsedArgs) as ParsedArgs;
+
+  Object.values(result).forEach((parsedArg) => {
+    parsedArg.value = parsedArg.defaultValue;
+  });
+
+  Deno.args.forEach((arg, index) => {
+    const parsedArgName = findFlag(arg, result);
+    if (parsedArgName && denoArgs.length > index + 1) {
+      result[parsedArgName].value = Deno.args[index + 1];
+    }
+  });
+
+  Object.values(result).forEach((parsedArg) => {
+    if (!parsedArg.value) {
+      throw `${parsedArg.flag} flag not set but required`;
+    }
+  });
+
+  return result;
+}
