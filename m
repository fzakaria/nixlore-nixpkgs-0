From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/45] fetchDenoDeps: rename test folder
Date: Mon, 20 Oct 2025 16:52:58 +0000
Message-ID: <453904.patch.ea43f4fba462@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/ea43f4fba4625adb38ab4d40c409348390f0a705
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/build-deno-package/default.nix      |    4 +-
 .../.gitignore                                |    1 +
 .../default.nix                               |   39 +
 .../fetchDenoDeps-integration-tests/deno.json |    5 +
 .../fetchDenoDeps-integration-tests/readme.md |   42 +
 .../fetchDenoDeps-integration-tests/shell.nix |   14 +
 .../src/fetcher.test.ts                       | 1223 +++++++++++++++++
 .../src/fileStructureTransformerNpm.test.ts   |  275 ++++
 .../fileStructureTransformerVendor.test.ts    |  254 ++++
 .../src/lockfileTransformer.test.ts           |  366 +++++
 .../src/types.d.ts                            |   36 +
 .../src/utils.ts                              |  211 +++
 .../integration-tests/.gitignore              |    1 -
 .../integration-tests/default.nix             |   39 -
 .../integration-tests/deno.json               |    5 -
 .../integration-tests/readme.md               |   42 -
 .../integration-tests/shell.nix               |   14 -
 .../integration-tests/src/fetcher.test.ts     | 1223 -----------------
 .../src/fileStructureTransformerNpm.test.ts   |  275 ----
 .../fileStructureTransformerVendor.test.ts    |  254 ----
 .../src/lockfileTransformer.test.ts           |  366 -----
 .../integration-tests/src/types.d.ts          |   36 -
 .../integration-tests/src/utils.ts            |  211 ---
 23 files changed, 2468 insertions(+), 2468 deletions(-)
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/.gitignore
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/default.nix
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/deno.json
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/readme.md
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/shell.nix
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
 create mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/.gitignore
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/default.nix
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/deno.json
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/readme.md
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/shell.nix
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/src/fetcher.test.ts
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerNpm.test.ts
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerVendor.test.ts
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/src/types.d.ts
 delete mode 100644 pkgs/test/build-deno-package/integration-tests/src/utils.ts

diff --git a/pkgs/test/build-deno-package/default.nix b/pkgs/test/build-deno-package/default.nix
index 8e29295535cd..b975d690c31f 100644
--- a/pkgs/test/build-deno-package/default.nix
+++ b/pkgs/test/build-deno-package/default.nix
@@ -1,2 +1,2 @@
-{ pkgs }:
-(pkgs.callPackage ./integration-tests { }) // (pkgs.callPackage ./fetchDenoDeps-e2e-tests { })
+{ callPackage }:
+(callPackage ./fetchDenoDeps-integration-tests { }) // (callPackage ./fetchDenoDeps-e2e-tests { })
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/.gitignore b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/.gitignore
new file mode 100644
index 000000000000..5942ea3a153e
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/.gitignore
@@ -0,0 +1 @@
+.deno/
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/default.nix b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/default.nix
new file mode 100644
index 000000000000..e2b2d61a4238
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetch-deno-deps-scripts,
+  deno,
+  diff-so-fancy,
+  static-web-server,
+}:
+let
+  denoJson = builtins.fromJSON (builtins.readFile ./deno.json);
+in
+{
+  fetchDenoDeps-integration-tests = stdenvNoCC.mkDerivation {
+    pname = denoJson.name;
+    inherit (denoJson) version;
+    DENO_DIR = "./.deno";
+    src = lib.fileset.toSource {
+      root = ./.;
+      fileset = lib.fileset.unions [
+        ./src
+        ./deno.json
+      ];
+    };
+    buildPhase = ''
+      deno test --allow-all ./src/lockfileTransformer.test.ts -- lockfile-transformer
+      deno test --allow-all ./src/fetcher.test.ts -- single-fod-fetcher
+      deno test --allow-all ./src/fileStructureTransformerNpm.test.ts -- file-structure-transformer-npm
+      deno test --allow-all ./src/fileStructureTransformerVendor.test.ts -- file-structure-transformer-vendor
+      touch $out
+    '';
+    nativeBuildInputs = [
+      deno
+      fetch-deno-deps-scripts.deno
+      fetch-deno-deps-scripts.rust
+      diff-so-fancy
+      static-web-server
+    ];
+  };
+}
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/deno.json b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/deno.json
new file mode 100644
index 000000000000..f8606c6027f5
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/deno.json
@@ -0,0 +1,5 @@
+{
+  "name": "fetchDenoDeps-integration-tests",
+  "exports": "",
+  "version": "0.1.0"
+}
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/readme.md b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/readme.md
new file mode 100644
index 000000000000..45273e7afcb9
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/readme.md
@@ -0,0 +1,42 @@
+# Integration Tests
+
+These tests are supposed to check the individual steps of the fetcher and the builder
+1. (Lockfile transformer) deno lockfile to common lockfile format
+2. (fetcher) common lockfile format, used to fetch packages, and produces common lockfile format with filled in paths
+3. (file transformer) common lockfile format with filled in paths and fetched packages at those paths
+are transformed to the directory structure that deno can consume
+
+## Design Constrains
+
+The tests were consciously not written as unit test,
+tightly coupled to the language that the individual scripts are written in.
+
+Instead, they are written as integration tests, which
+- don't care about the scripts language (other than how they are executed)
+- treat the scripts as black boxes
+- use the actual file system, and avoid the need for file system abstraction in the scripts.
+Those abstractions would create tight coupling to the language again.
+- use fixtures (`(input, expected output) pairs`) to check, whether the scripts are doing what they are supposed to
+- don't have fixture files directly on disk an commit them to git, instead have them in code and realize them when needed at test runtime
+
+Also, to be fully reproducible, since the tests are written with deno,
+and can't use the very deno build helper they try to test (chicken egg problem),
+they can't use any external imports.
+
+## Test Design
+
+A test looks roughly like this:
+
+Inputs:
+- Array of (virtual) input files
+- Array of expected (virtual) output files
+
+Functionality:
+- ensure input files are realized on disk
+- run the script to be tested and feed it the input files, using CLI args
+- (for the fetching step) use a mock server to serve files from the inputs
+- read the output files of the script and compare them to the expected outputs
+- to make the test output actually useful, it uses a fancy diff package
+
+Outputs:
+- Either Success, or Failure with a fancy diff, what files were not as expected
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/shell.nix b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/shell.nix
new file mode 100644
index 000000000000..b651b0a73080
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/shell.nix
@@ -0,0 +1,14 @@
+let
+  inherit (import ../../../../default.nix { }) pkgs;
+
+in
+pkgs.mkShell {
+  buildInputs = with pkgs; [
+    deno
+    diff-so-fancy
+    static-web-server
+  ];
+
+  DENO_DIR = "./.deno";
+  shellHook = '''';
+}
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
new file mode 100644
index 000000000000..0bb655f30e7e
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fetcher.test.ts
@@ -0,0 +1,1223 @@
+import { argsToCommand, assertEq, dec, runTests } from "./utils.ts";
+import { Fixture, PreFn, Test, Vars, VirtualFS } from "./types.d.ts";
+
+type FetcherFixture = {
+  inJsrJsonContent: string;
+  inNpmJsonContent: string;
+  inHttpsJsonContent: string;
+  inServerFS: VirtualFS;
+  outVendoredJsonContent: string;
+  outNpmJsonContent: string;
+  outFetchedFilesFS: VirtualFS;
+  outStdout?: string;
+  outStderr?: string;
+};
+
+type ServerConfig = {
+  host: string;
+  port: string;
+  root: string;
+};
+
+function startMockServer(
+  serverConfig: ServerConfig,
+): PreFn {
+  return async () => {
+    await Deno.mkdir(serverConfig.root, { recursive: true });
+    const command = argsToCommand([
+      "static-web-server",
+      "--host",
+      serverConfig.host,
+      "--port",
+      serverConfig.port,
+      "--root",
+      serverConfig.root,
+    ], { stdout: "piped", stderr: "piped", stdin: "piped" });
+    console.log("starting server");
+    const p = command.spawn();
+    p.stdin.close();
+    const cleanupFn = async () => {
+      console.log("cleanup server");
+      p.kill();
+
+      const { code, stdout, stderr } = await p.output();
+      console.log(dec.decode(stdout));
+      console.log(dec.decode(stderr));
+      // assertEq(code, 0);
+
+      console.log("cleanup server done");
+    };
+    return cleanupFn;
+  };
+}
+
+const serverConfig = {
+  host: "127.0.0.1",
+  port: "8080",
+  root: "./serve",
+};
+
+const PLACEHOLDER = "$DOMAIN$";
+
+function fixtureFrom(f: FetcherFixture): { fixture: Fixture; preFn: PreFn } {
+  return {
+    fixture: _fixtureFrom(f, serverConfig),
+    preFn: startMockServer(serverConfig),
+  };
+}
+
+function checkOutFetchedFilesFs(f: FetcherFixture) {
+  function getOutPaths(jsonContent: string): Array<string> {
+    return (JSON.parse(jsonContent) as Array<any>).map((e: any) =>
+      e.outPath as string
+    );
+  }
+  const fetchedFilesFsExpected = [
+    ...getOutPaths(f.outNpmJsonContent),
+    ...getOutPaths(f.outVendoredJsonContent),
+  ].sort();
+  const fetchedFilesFsFromFixture = Object.keys(f.outFetchedFilesFS).sort();
+  assertEq(
+    fetchedFilesFsExpected,
+    fetchedFilesFsFromFixture,
+    "outFetchedFilesFS specified in fixture, do not equal outPaths in outVendoredJsonContent and outNpmJsonContent",
+  );
+}
+
+function replacePlaceholder(
+  f: FetcherFixture,
+  domain: string,
+): Omit<FetcherFixture, "inServerFS" | "outFetchedFilesFS"> {
+  function doReplace(s: string): string {
+    return s.replaceAll(PLACEHOLDER, domain);
+  }
+
+  return {
+    inJsrJsonContent: doReplace(f.inJsrJsonContent),
+    inNpmJsonContent: doReplace(f.inNpmJsonContent),
+    inHttpsJsonContent: doReplace(f.inHttpsJsonContent),
+    outVendoredJsonContent: doReplace(f.outVendoredJsonContent),
+    outNpmJsonContent: doReplace(f.outNpmJsonContent),
+    outStdout: doReplace(f.outStdout || ""),
+    outStderr: doReplace(f.outStderr || ""),
+  };
+}
+
+function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
+  const bin = Deno.args[0];
+  if (!bin) {
+    throw new Error("test expects cli args[0]: binary to execute");
+  }
+
+  const actualDomain = `http://${serverConfig.host}:${serverConfig.port}`;
+
+  const vars: Vars = {
+    "in-path-jsr": "./jsr.json",
+    "in-path-npm": "./npm.json",
+    "in-path-https": "./https.json",
+    "in-jsr-registry-url": actualDomain,
+    "out-path-vendored": "./vendor.json",
+    "out-path-npm": "./npm.json",
+    "out-path-prefix": "./out",
+  };
+
+  checkOutFetchedFilesFs(f);
+
+  const {
+    inJsrJsonContent,
+    inNpmJsonContent,
+    inHttpsJsonContent,
+    outVendoredJsonContent,
+    outNpmJsonContent,
+    outStdout,
+    outStderr,
+  } = replacePlaceholder(f, actualDomain);
+
+  return {
+    inputs: {
+      args: [
+        bin,
+        "--in-path-jsr",
+        vars["in-path-jsr"],
+        "--in-path-npm",
+        vars["in-path-npm"],
+        "--in-path-https",
+        vars["in-path-https"],
+        "--in-jsr-registry-url",
+        vars["in-jsr-registry-url"],
+        "--out-path-vendored",
+        vars["out-path-vendored"],
+        "--out-path-npm",
+        vars["out-path-npm"],
+        "--out-path-prefix",
+        vars["out-path-prefix"],
+      ],
+      files: [
+        {
+          path: vars["in-path-jsr"],
+          isReal: false,
+          content: inJsrJsonContent,
+        },
+        {
+          path: vars["in-path-npm"],
+          isReal: false,
+          content: inNpmJsonContent,
+        },
+        {
+          path: vars["in-path-https"],
+          isReal: false,
+          content: inHttpsJsonContent,
+        },
+        ...Object.entries(f.inServerFS).map(([path, content]) => ({
+          path: `${serverConfig.root}/${path}`,
+          isReal: false,
+          content,
+        })),
+      ],
+    },
+    outputs: {
+      files: {
+        expected: [
+          {
+            path: `${vars["out-path-prefix"]}/${vars["out-path-npm"]}`,
+            isReal: false,
+            content: JSON.stringify(JSON.parse(outNpmJsonContent), null, 2),
+          },
+          {
+            path: `${vars["out-path-prefix"]}/${vars["out-path-vendored"]}`,
+            isReal: false,
+            content: JSON.stringify(
+              JSON.parse(outVendoredJsonContent),
+              null,
+              2,
+            ),
+          },
+          ...Object.entries(f.outFetchedFilesFS).map(([path, content]) => ({
+            path: `${vars["out-path-prefix"]}/${path}`,
+            isReal: false,
+            content,
+          })),
+        ],
+      },
+      console: {
+        expected: {
+          stderr: outStderr || "",
+        },
+      },
+    },
+  };
+}
+
+const lockfileTransformerTests: Array<Test> = [
+  {
+    name: "empty",
+    ...fixtureFrom({
+      inJsrJsonContent: `[]`,
+      inNpmJsonContent: `[]`,
+      inHttpsJsonContent: `[]`,
+      inServerFS: {},
+      outVendoredJsonContent: `[]`,
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {},
+    }),
+  },
+
+  {
+    name: "https_normal",
+    ...fixtureFrom({
+      inJsrJsonContent: `[]`,
+      inNpmJsonContent: `[]`,
+      inHttpsJsonContent: `[
+{
+  "url": "${PLACEHOLDER}/file1",
+  "hash": "hash1",
+  "hashAlgo": "sha256",
+  "meta": {
+    "registry": "${PLACEHOLDER}"
+  }
+}
+]`,
+      inServerFS: { "file1": "file1_content" },
+      outVendoredJsonContent: `
+[
+  {
+    "url": "${PLACEHOLDER}/file1",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "${PLACEHOLDER}"
+    },
+    "outPath": "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  }
+]`,
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {
+        "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=": "file1_content",
+      },
+    }),
+  },
+
+  {
+    name: "https_original_url_override",
+    ...fixtureFrom({
+      inJsrJsonContent: `[]`,
+      inNpmJsonContent: `[]`,
+      inHttpsJsonContent: `[
+{
+  "url": "${PLACEHOLDER}/file2",
+  "hash": "hash2",
+  "hashAlgo": "sha256",
+  "meta": {
+    "registry": "${PLACEHOLDER}",
+    "original_url": "original_url"
+  }
+}
+]`,
+      inServerFS: { "file2": "file2_content" },
+      outVendoredJsonContent: `
+[
+  {
+    "url": "original_url",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "${PLACEHOLDER}",
+      "original_url": "original_url"
+    },
+    "outPath": "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  }
+]`,
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {
+        "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=": "file2_content",
+      },
+    }),
+  },
+
+  {
+    name: "npm_normal",
+    ...fixtureFrom({
+      inJsrJsonContent: `[]`,
+      inNpmJsonContent: `[
+  {
+    "url": "${PLACEHOLDER}/file1",
+    "hash": "hash1",
+    "hashAlgo": "sha512",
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
+  },
+  {
+    "url": "${PLACEHOLDER}/file2",
+    "hash": "hash2",
+    "hashAlgo": "sha512",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope2/package2@version2",
+        "registry": "npm",
+        "scope": "scope2",
+        "name": "package2",
+        "version": "version2",
+        "suffix": null
+      }
+    }
+  }
+      ]`,
+      inHttpsJsonContent: `[]`,
+      inServerFS: { "file1": "file1_content", "file2": "file2_content" },
+      outVendoredJsonContent: `[]`,
+      outNpmJsonContent: `
+[
+  {
+    "url": "${PLACEHOLDER}/file1",
+    "hash": "hash1",
+    "hashAlgo": "sha512",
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
+    },
+    "outPath": "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/file2",
+    "hash": "hash2",
+    "hashAlgo": "sha512",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope2/package2@version2",
+        "registry": "npm",
+        "scope": "scope2",
+        "name": "package2",
+        "version": "version2",
+        "suffix": null
+      }
+    },
+    "outPath": "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "@scope1/package1/registry.json",
+    "hash": "",
+    "hashAlgo": "sha256",
+    "outPath": "HJfXafivJOS+C7ZOGAXXpmYtUa86mstKBwPeYkjunEE=",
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
+  },
+  {
+    "url": "@scope2/package2/registry.json",
+    "hash": "",
+    "hashAlgo": "sha256",
+    "outPath": "zJgDfa3MO3f2+wwqhxdbP130NF+Yb52EaaLJTbCQhjY=",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope2/package2@version2",
+        "registry": "npm",
+        "scope": "scope2",
+        "name": "package2",
+        "version": "version2",
+        "suffix": null
+      }
+    }
+  }
+]
+      `,
+      outFetchedFilesFS: {
+        "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=": "file1_content",
+        "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=": "file2_content",
+        "HJfXafivJOS+C7ZOGAXXpmYtUa86mstKBwPeYkjunEE=": `{
+  "name": "package1",
+  "dist-tags": {},
+  "_deno.etag": "",
+  "versions": {
+    "version1": {
+      "version": "version1",
+      "dist": {
+        "tarball": ""
+      },
+      "bin": {}
+    }
+  }
+}`,
+        "zJgDfa3MO3f2+wwqhxdbP130NF+Yb52EaaLJTbCQhjY=": `{
+  "name": "package2",
+  "dist-tags": {},
+  "_deno.etag": "",
+  "versions": {
+    "version2": {
+      "version": "version2",
+      "dist": {
+        "tarball": ""
+      },
+      "bin": {}
+    }
+  }
+}`,
+      },
+    }),
+  },
+
+  {
+    name: "npm_same_name_different_version",
+    ...fixtureFrom({
+      inJsrJsonContent: `[]`,
+      inNpmJsonContent: `[
+  {
+    "url": "${PLACEHOLDER}/file1",
+    "hash": "hash1",
+    "hashAlgo": "sha512",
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
+  },
+  {
+    "url": "${PLACEHOLDER}/file2",
+    "hash": "hash2",
+    "hashAlgo": "sha512",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope1/package1@version2",
+        "registry": "npm",
+        "scope": "scope1",
+        "name": "package1",
+        "version": "version2",
+        "suffix": null
+      }
+    }
+  }
+      ]`,
+      inHttpsJsonContent: `[]`,
+      inServerFS: { "file1": "file1_content", "file2": "file2_content" },
+      outVendoredJsonContent: `[]`,
+      outNpmJsonContent: `
+[
+  {
+    "url": "${PLACEHOLDER}/file1",
+    "hash": "hash1",
+    "hashAlgo": "sha512",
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
+    },
+    "outPath": "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/file2",
+    "hash": "hash2",
+    "hashAlgo": "sha512",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope1/package1@version2",
+        "registry": "npm",
+        "scope": "scope1",
+        "name": "package1",
+        "version": "version2",
+        "suffix": null
+      }
+    },
+    "outPath": "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "@scope1/package1/registry.json",
+    "hash": "",
+    "hashAlgo": "sha256",
+    "outPath": "HJfXafivJOS+C7ZOGAXXpmYtUa86mstKBwPeYkjunEE=",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope1/package1@version1",
+        "registry": "npm",
+        "scope": "scope1",
+        "name": "package1",
+        "version": "version1",
+        "suffix": null
+      },
+      "otherPackageSpecifiers": [
+        {
+          "fullString": "@scope1/package1@version2",
+          "registry": "npm",
+          "scope": "scope1",
+          "name": "package1",
+          "version": "version2",
+          "suffix": null
+        }
+      ]
+    }
+  }
+]`,
+      outFetchedFilesFS: {
+        "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=": "file1_content",
+        "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=": "file2_content",
+        "HJfXafivJOS+C7ZOGAXXpmYtUa86mstKBwPeYkjunEE=": `{
+  "name": "package1",
+  "dist-tags": {},
+  "_deno.etag": "",
+  "versions": {
+    "version1": {
+      "version": "version1",
+      "dist": {
+        "tarball": ""
+      },
+      "bin": {}
+    },
+    "version2": {
+      "version": "version2",
+      "dist": {
+        "tarball": ""
+      },
+      "bin": {}
+    }
+  }
+}`,
+      },
+    }),
+  },
+
+  {
+    name: "jsr_normal",
+    ...fixtureFrom({
+      inJsrJsonContent: `[
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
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
+    "/file2": { "size": 1, "checksum": "hash2" }
+  },
+  "moduleGraph1": {
+    "/file2": {}
+  },
+  "exports": {
+    ".": "./file2"
+  }
+}`,
+        "@scope/package/version1/file2": "file2_content",
+      },
+      outVendoredJsonContent: `
+[
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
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
+    },
+    "outPath": "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=",
+    "headers": {
+      "content-type": "application/json"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1/file2",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "ZS2orl8MomYoRTcvFcGUK8cR3iQqWPpFbe3X2n5JIJQ=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/meta.json",
+    "hash": "",
+    "hashAlgo": "sha256",
+    "outPath": "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=",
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
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {
+        "ZS2orl8MomYoRTcvFcGUK8cR3iQqWPpFbe3X2n5JIJQ=": "file2_content",
+        "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=": `{
+  "name": "package",
+  "scope": "scope",
+  "latest": "version1",
+  "versions": {
+    "version1": {}
+  }
+}`,
+        "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=": `{
+  "manifest": {
+    "/file2": { "size": 1, "checksum": "hash2" }
+  },
+  "moduleGraph1": {
+    "/file2": {}
+  },
+  "exports": {
+    ".": "./file2"
+  }
+}`,
+      },
+    }),
+  },
+
+  {
+    name: "jsr_same_name_different_version",
+    ...fixtureFrom({
+      inJsrJsonContent: `[
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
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
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version2_meta.json",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "jsr",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version2",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version2",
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
+    "/file1": { "size": 1, "checksum": "hash2" }
+  },
+  "moduleGraph1": {
+    "/file1": {}
+  },
+  "exports": {
+    ".": "./file1"
+  }
+}`,
+        "@scope/package/version2_meta.json": `{
+  "manifest": {
+    "/file2": { "size": 1, "checksum": "hash2" }
+  },
+  "moduleGraph1": {
+    "/file2": {}
+  },
+  "exports": {
+    ".": "./file2"
+  }
+}`,
+        "@scope/package/version1/file1": "file1_content",
+        "@scope/package/version2/file2": "file2_content",
+      },
+      outVendoredJsonContent: `
+[
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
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
+    },
+    "outPath": "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=",
+    "headers": {
+      "content-type": "application/json"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1/file1",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "e0_ikqYUmXwwhLQX9Knb8udGb06OtTa2aj70CfVldR0=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version2_meta.json",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "jsr",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version2",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version2",
+        "suffix": null
+      }
+    },
+    "outPath": "KQ5N5yM__YJBNzLFQdW_5QAD0gjbxac+y2HoBs6o0Ng=",
+    "headers": {
+      "content-type": "application/json"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version2/file2",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version2",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version2",
+        "suffix": null
+      }
+    },
+    "outPath": "j0KcQTwaVwucALJk02QJBawei0tpH4IPEPjaKt37g+o=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/meta.json",
+    "hash": "",
+    "hashAlgo": "sha256",
+    "outPath": "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=",
+    "meta": {
+      "registry": "jsr",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      },
+      "otherPackageSpecifiers": [
+        {
+          "fullString": "@scope/package@version2",
+          "registry": "jsr",
+          "scope": "scope",
+          "name": "package",
+          "version": "version2",
+          "suffix": null
+        }
+      ]
+    }
+  }
+]`,
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {
+        "KQ5N5yM__YJBNzLFQdW_5QAD0gjbxac+y2HoBs6o0Ng=": `{
+  "manifest": {
+    "/file2": { "size": 1, "checksum": "hash2" }
+  },
+  "moduleGraph1": {
+    "/file2": {}
+  },
+  "exports": {
+    ".": "./file2"
+  }
+}`,
+        "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=": `{
+  "name": "package",
+  "scope": "scope",
+  "latest": "version1",
+  "versions": {
+    "version1": {},
+    "version2": {}
+  }
+}`,
+        "e0_ikqYUmXwwhLQX9Knb8udGb06OtTa2aj70CfVldR0=": `file1_content`,
+        "j0KcQTwaVwucALJk02QJBawei0tpH4IPEPjaKt37g+o=": `file2_content`,
+        "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=": `{
+  "manifest": {
+    "/file1": { "size": 1, "checksum": "hash2" }
+  },
+  "moduleGraph1": {
+    "/file1": {}
+  },
+  "exports": {
+    ".": "./file1"
+  }
+}`,
+      },
+    }),
+  },
+
+  {
+    name: "jsr_module_graphs",
+    ...fixtureFrom({
+      inJsrJsonContent: `[
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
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
+    "/file1": { "size": 1, "checksum": "hash1" },
+    "/file2": { "size": 1, "checksum": "hash2" },
+    "/file3": { "size": 1, "checksum": "hash3" },
+    "/file4": { "size": 1, "checksum": "hash4" },
+    "/dir1/file1_1": { "size": 1, "checksum": "hash1_1" },
+    "/dir1/dir2/file2_1": { "size": 1, "checksum": "hash2_1" }
+  },
+  "moduleGraph2": {
+    "/file1": {
+      "dependencies": [
+        {
+          "type": "static",
+          "specifier": "./file2"
+        },
+        {
+          "type": "dynamic",
+          "argument": "./file3"
+        },
+        {
+          "type": "dynamic",
+          "argument": "npm:this_should_be_skipped@version"
+        }
+      ]
+    },
+    "/dir1/file1_1": {
+      "dependencies": [
+        {
+          "type": "static",
+          "specifier": "./dir2/file2_1"
+        },
+        {
+          "type": "static",
+          "specifier": "../file1"
+        }
+      ]
+    }
+  },
+  "exports": {
+    ".": "./file1",
+    "./file10": "./file4"
+  }
+}`,
+        "@scope/package/version1/file1": "file1_content",
+        "@scope/package/version1/file2": "file2_content",
+        "@scope/package/version1/file3": "file3_content",
+        "@scope/package/version1/file4": "file4_content",
+        "@scope/package/version1/dir1/file1_1": "file1_1_content",
+        "@scope/package/version1/dir1/dir2/file2_1": "file2_1_content",
+      },
+      outVendoredJsonContent: `[
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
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
+    },
+    "outPath": "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=",
+    "headers": {
+      "content-type": "application/json"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1/file1",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "e0_ikqYUmXwwhLQX9Knb8udGb06OtTa2aj70CfVldR0=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1/dir1/file1_1",
+    "hash": "hash1_1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "0wgrfnzfenzwHYPAwZSBVqh0rq3XRzDS4g96uMfmYAM=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1/file4",
+    "hash": "hash4",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "cmcw_vUVuY6L_EF2yyTjJoxH4L8R8LJNnRUccBbwkKg=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1/file2",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "ZS2orl8MomYoRTcvFcGUK8cR3iQqWPpFbe3X2n5JIJQ=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1/file3",
+    "hash": "hash3",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "JE2zACDz1Is1AFnxriQq+SXIDOoxb34Ri97EnWECfR8=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/version1/dir1/dir2/file2_1",
+    "hash": "hash2_1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "jsr",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "umK2ZgwajOgbColbdZe8DkUwB1GO0xT6DemFRluvwD0=",
+    "headers": {
+      "content-type": "application/octet-stream"
+    }
+  },
+  {
+    "url": "${PLACEHOLDER}/@scope/package/meta.json",
+    "hash": "",
+    "hashAlgo": "sha256",
+    "outPath": "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=",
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
+      outNpmJsonContent: `[]`,
+      outFetchedFilesFS: {
+        "e0_ikqYUmXwwhLQX9Knb8udGb06OtTa2aj70CfVldR0=": `file1_content`,
+        "ZS2orl8MomYoRTcvFcGUK8cR3iQqWPpFbe3X2n5JIJQ=": `file2_content`,
+        "JE2zACDz1Is1AFnxriQq+SXIDOoxb34Ri97EnWECfR8=": `file3_content`,
+        "cmcw_vUVuY6L_EF2yyTjJoxH4L8R8LJNnRUccBbwkKg=": `file4_content`,
+        "0wgrfnzfenzwHYPAwZSBVqh0rq3XRzDS4g96uMfmYAM=": `file1_1_content`,
+        "umK2ZgwajOgbColbdZe8DkUwB1GO0xT6DemFRluvwD0=": `file2_1_content`,
+        "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=": `{
+  "manifest": {
+    "/file1": { "size": 1, "checksum": "hash1" },
+    "/file2": { "size": 1, "checksum": "hash2" },
+    "/file3": { "size": 1, "checksum": "hash3" },
+    "/file4": { "size": 1, "checksum": "hash4" },
+    "/dir1/file1_1": { "size": 1, "checksum": "hash1_1" },
+    "/dir1/dir2/file2_1": { "size": 1, "checksum": "hash2_1" }
+  },
+  "moduleGraph2": {
+    "/file1": {
+      "dependencies": [
+        {
+          "type": "static",
+          "specifier": "./file2"
+        },
+        {
+          "type": "dynamic",
+          "argument": "./file3"
+        },
+        {
+          "type": "dynamic",
+          "argument": "npm:this_should_be_skipped@version"
+        }
+      ]
+    },
+    "/dir1/file1_1": {
+      "dependencies": [
+        {
+          "type": "static",
+          "specifier": "./dir2/file2_1"
+        },
+        {
+          "type": "static",
+          "specifier": "../file1"
+        }
+      ]
+    }
+  },
+  "exports": {
+    ".": "./file1",
+    "./file10": "./file4"
+  }
+}`,
+        "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=": `{
+  "name": "package",
+  "scope": "scope",
+  "latest": "version1",
+  "versions": {
+    "version1": {}
+  }
+}`,
+      },
+    }),
+  },
+];
+
+runTests(lockfileTransformerTests);
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
new file mode 100644
index 000000000000..f2cd137bf5ee
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerNpm.test.ts
@@ -0,0 +1,275 @@
+import {
+  argsToCommand,
+  assertEq,
+  dec,
+  runTests,
+  virtualFileToFs,
+} from "./utils.ts";
+import {
+  Fixture,
+  NestedVirtualFS,
+  PreFn,
+  Test,
+  Vars,
+  VirtualFile,
+  VirtualFS,
+} from "./types.d.ts";
+
+type FileStructureTransformerFixture = {
+  inNpmJsonContent: string;
+  inFetchedFilesFS: NestedVirtualFS;
+  inRegistryJsonFilesFS: VirtualFS;
+  outTransformedFilesFS: VirtualFS;
+  outStdout?: string;
+  outStderr?: string;
+};
+
+async function toArchive(
+  outPath: string,
+  fs: VirtualFS,
+) {
+  const files = Object.entries(fs).map(([path, content]) => ({
+    path: `./${path}`,
+    isReal: false,
+    content,
+  }));
+  await Promise.all(files.map(virtualFileToFs));
+
+  // mimic how `npm pack` creates archives
+  const command = argsToCommand([
+    "tar",
+    "-czf",
+    outPath,
+    "--transform",
+    "s,^,package/,",
+    ...files.map((v) => v.path),
+  ]);
+  const { code, stdout, stderr } = await command.output();
+  if (code !== 0) {
+    console.log(dec.decode(stdout));
+    console.log(dec.decode(stderr));
+  }
+  assertEq(code, 0, "archiving failed");
+}
+
+function createArchives(f: FileStructureTransformerFixture): PreFn {
+  return async () => {
+    await Promise.all(
+      Object.entries(f.inFetchedFilesFS).map(([path, archiveFS]) =>
+        toArchive(path, archiveFS)
+      ),
+    );
+  };
+}
+
+function fixtureFrom(
+  f: FileStructureTransformerFixture,
+): { fixture: Fixture; preFn: PreFn } {
+  return {
+    fixture: _fixtureFrom(f),
+    preFn: createArchives(f),
+  };
+}
+
+function checkFilesFs(f: FileStructureTransformerFixture) {
+  function getOutPaths(jsonContent: string): Array<string> {
+    return (JSON.parse(jsonContent) as Array<any>).map((e: any) =>
+      e.outPath as string
+    );
+  }
+  const inFilesExpected = [
+    ...getOutPaths(f.inNpmJsonContent),
+  ].sort();
+
+  const inFilesActual =
+    [
+      ...Object.keys(f.inFetchedFilesFS),
+      ...Object.keys(f.inRegistryJsonFilesFS),
+    ].sort()
+
+  assertEq(
+    inFilesExpected,
+    inFilesActual,
+    "outPaths in npm.json don't match files in inFetchedFilesFS and inRegistryJsonFilesFS",
+  );
+
+  const inFilesExtractedActual = [
+    ...Object.values(f.inFetchedFilesFS).map((v) => Object.keys(v)).flat(),
+    ...Object.keys(f.inRegistryJsonFilesFS),
+  ].sort();
+
+  const transformedFilesFromFixture = Object.keys(f.outTransformedFilesFS)
+    .sort();
+
+  if (
+    inFilesExtractedActual.length !==
+      transformedFilesFromFixture.length
+  ) {
+    console.log("inFilesActual:", inFilesActual);
+    console.log("transformedFiles:", transformedFilesFromFixture);
+    console.log(
+      "files in inFetchedFilesFS and inRegistryJsonFilesFS do not match outTransformedFilesFS",
+    );
+  }
+}
+
+function _fixtureFrom(
+  f: FileStructureTransformerFixture,
+): Fixture {
+  const bin = Deno.args[0];
+  if (!bin) {
+    throw new Error("test expects cli args[0]: binary to execute");
+  }
+
+  const vars: Vars = {
+    "in-path": "./npm.json",
+    "cache-path": "./deno-cache",
+  };
+
+  checkFilesFs(f);
+
+  return {
+    inputs: {
+      args: [
+        bin,
+        "--in-path",
+        vars["in-path"],
+        "--cache-path",
+        vars["cache-path"],
+      ],
+      files: [
+        {
+          path: vars["in-path"],
+          isReal: false,
+          content: f.inNpmJsonContent,
+        },
+        ...Object.entries(f.inRegistryJsonFilesFS).map(([path, content]) => ({
+          path,
+          isReal: false,
+          content,
+        })),
+      ],
+    },
+    outputs: {
+      files: {
+        expected: [
+          ...Object.entries(f.outTransformedFilesFS).map(([path, content]) => ({
+            path: `${vars["cache-path"]}/${path}`,
+            isReal: false,
+            content,
+          })),
+        ],
+      },
+      console: {
+        expected: {
+          stderr: f.outStderr || "",
+          stdout: f.outStdout || "",
+        },
+      },
+    },
+  };
+}
+
+const lockfileTransformerTests: Array<Test> = [
+  {
+    name: "normal",
+    ...fixtureFrom(
+      {
+        inNpmJsonContent: `[
+  {
+    "url": "url1",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "npm",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "archive1.tgz"
+  }
+]`,
+        inFetchedFilesFS: {
+          "archive1.tgz": {
+            "src/file1": "file1_content",
+            "file2": "file2_content",
+          },
+        },
+        inRegistryJsonFilesFS: {},
+        outTransformedFilesFS: {
+          "npm/registry.npmjs.org/@scope/package/version1/src/file1":
+            "file1_content",
+          "npm/registry.npmjs.org/@scope/package/version1/file2":
+            "file2_content",
+        },
+      },
+    ),
+  },
+  {
+    name: "registry.json",
+    ...fixtureFrom(
+      {
+        inNpmJsonContent: `[
+  {
+    "url": "url1/archive1.tgz",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "npm",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "archive1.tgz"
+  },
+  {
+    "url": "registry.json",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "npm",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "registry_json1"
+  }
+]`,
+        inFetchedFilesFS: {
+          "archive1.tgz": {
+            "src/file1": "file1_content",
+            "file2": "file2_content",
+          },
+        },
+        inRegistryJsonFilesFS: {
+          "registry_json1": "registry_json1_content",
+        },
+        outTransformedFilesFS: {
+          "npm/registry.npmjs.org/@scope/package/version1/src/file1":
+            "file1_content",
+          "npm/registry.npmjs.org/@scope/package/version1/file2":
+            "file2_content",
+          "npm/registry.npmjs.org/@scope/package/registry.json":
+            "registry_json1_content",
+        },
+      },
+    ),
+  },
+];
+
+runTests(lockfileTransformerTests);
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
new file mode 100644
index 000000000000..ec7d64f8fd22
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/fileStructureTransformerVendor.test.ts
@@ -0,0 +1,254 @@
+import {
+  argsToCommand,
+  assertEq,
+  dec,
+  globalPathPrefix,
+  runTests,
+  virtualFileToFs,
+} from "./utils.ts";
+import {
+  Fixture,
+  NestedVirtualFS,
+  PreFn,
+  Test,
+  Vars,
+  VirtualFile,
+  VirtualFS,
+} from "./types.d.ts";
+
+type FileStructureTransformerFixture = {
+  inVendorJsonContent: string;
+  inFetchedFilesFS: VirtualFS;
+  outTransformedFilesFS: VirtualFS;
+  outStdout?: string;
+  outStderr?: string;
+};
+
+function checkFilesFs(f: FileStructureTransformerFixture) {
+  function getOutPaths(jsonContent: string): Array<string> {
+    return (JSON.parse(jsonContent) as Array<any>).map((e: any) =>
+      e.outPath as string
+    );
+  }
+  const inFilesExpected = [
+    ...getOutPaths(f.inVendorJsonContent),
+  ].sort();
+
+  const inFilesActual = [
+    ...Object.keys(f.inFetchedFilesFS),
+  ].sort();
+
+  assertEq(
+    inFilesExpected,
+    inFilesActual,
+    "outPaths in npm.json don't match files in inFetchedFilesFS",
+  );
+
+  const inFilesExtractedActual = [
+    ...Object.values(f.inFetchedFilesFS).map((v) => Object.keys(v)).flat(),
+    "manifest.json",
+  ].sort();
+
+  const transformedFilesFromFixture = Object.keys(f.outTransformedFilesFS)
+    .sort();
+
+  if (
+    inFilesExtractedActual.length !==
+      transformedFilesFromFixture.length
+  ) {
+    console.log("inFilesActual:", inFilesActual);
+    console.log("transformedFiles:", transformedFilesFromFixture);
+    console.log(
+      "files in inFetchedFilesFS and inRegistryJsonFilesFS do not match outTransformedFilesFS",
+    );
+  }
+}
+
+function fixtureFrom(
+  f: FileStructureTransformerFixture,
+): Fixture {
+  const bin = Deno.args[0];
+  if (!bin) {
+    throw new Error("test expects cli args[0]: binary to execute");
+  }
+
+  function pathToAbs(path: string) {
+    return `${Deno.cwd()}/${globalPathPrefix}/${path}`;
+  }
+
+  const vars: Vars = {
+    "url-file-map": pathToAbs("./vendor.json"),
+    "cache-path": pathToAbs("./deno-cache"),
+    "vendor-path": pathToAbs("./vendor"),
+  };
+
+  // checkFilesFs(f);
+
+  return {
+    inputs: {
+      args: [
+        bin,
+        "--url-file-map",
+        vars["url-file-map"],
+        "--cache-path",
+        vars["cache-path"],
+        "--vendor-path",
+        vars["vendor-path"],
+      ],
+      files: [
+        {
+          path: vars["url-file-map"],
+          isReal: false,
+          content: f.inVendorJsonContent,
+        },
+        ...Object.entries(f.inFetchedFilesFS).map(([path, content]) => ({
+          path,
+          isReal: false,
+          content,
+        })),
+      ],
+    },
+    outputs: {
+      files: {
+        expected: [
+          ...Object.entries(f.outTransformedFilesFS).map(([path, content]) => ({
+            path: `${vars["vendor-path"]}/${path}`,
+            isReal: false,
+            content,
+          })),
+        ],
+      },
+      console: {
+        expected: {
+          stderr: f.outStderr || "",
+          stdout: f.outStdout || "",
+        },
+      },
+    },
+  };
+}
+
+const lockfileTransformerTests: Array<Test> = [
+  {
+    name: "jsr_2_files_1_package",
+    fixture: fixtureFrom(
+      {
+        inVendorJsonContent: `[
+  {
+    "url": "https://jsr.io/@scope1/package1/version1/src/file1",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "jsr",
+      "packageSpecifier": {
+        "fullString": "@scope1/package1@version1",
+        "registry": "jsr",
+        "scope": "scope1",
+        "name": "package1",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "src/file1"
+  },
+  {
+    "url": "https://jsr.io/@scope1/package1/version1/file2",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "jsr",
+      "packageSpecifier": {
+        "fullString": "@scope1/package1@version1",
+        "registry": "jsr",
+        "scope": "scope1",
+        "name": "package1",
+        "version": "version1",
+        "suffix": null
+      }
+    },
+    "outPath": "file2"
+  }
+]`,
+        inFetchedFilesFS: {
+          "src/file1": "file1_content",
+          "file2": "file2_content",
+        },
+        outTransformedFilesFS: {
+          "manifest.json": `{
+  "modules": {
+    "https://jsr.io/@scope1/package1/version1/file2": {},
+    "https://jsr.io/@scope1/package1/version1/src/file1": {}
+  }
+}`,
+          "jsr.io/@scope1/package1/version1/src/#file1_c147e.js":
+            "file1_content",
+          "jsr.io/@scope1/package1/version1/#file2_33778.js": "file2_content",
+        },
+      },
+    ),
+  },
+  {
+    name: "jsr_2_files_2_packages",
+    fixture: fixtureFrom(
+      {
+        inVendorJsonContent: `[
+  {
+    "url": "https://jsr.io/@scope1/package1/version1/file1",
+    "outPath": "file1"
+  },
+  {
+    "url": "https://jsr.io/@scope2/package2/version1/file2",
+    "outPath": "file2"
+  }
+]`,
+        inFetchedFilesFS: {
+          "file1": "file1_content",
+          "file2": "file2_content",
+        },
+        outTransformedFilesFS: {
+          "manifest.json": `{
+  "modules": {
+    "https://jsr.io/@scope1/package1/version1/file1": {},
+    "https://jsr.io/@scope2/package2/version1/file2": {}
+  }
+}`,
+          "jsr.io/@scope1/package1/version1/#file1_c147e.js": "file1_content",
+          "jsr.io/@scope2/package2/version1/#file2_33778.js": "file2_content",
+        },
+      },
+    ),
+  },
+  {
+    name: "jsr_and_https",
+    fixture: fixtureFrom(
+      {
+        inVendorJsonContent: `[
+  {
+    "url": "https://esm.sh/@scope1/package1/version1/file1",
+    "outPath": "file1"
+  },
+  {
+    "url": "https://jsr.io/@scope2/package2/version1/file2",
+    "outPath": "file2"
+  }
+]`,
+        inFetchedFilesFS: {
+          "file1": "file1_content",
+          "file2": "file2_content",
+        },
+        outTransformedFilesFS: {
+          "manifest.json": `{
+  "modules": {
+    "https://esm.sh/@scope1/package1/version1/file1": {},
+    "https://jsr.io/@scope2/package2/version1/file2": {}
+  }
+}`,
+          "esm.sh/@scope1/package1/version1/#file1_c147e.js": "file1_content",
+          "jsr.io/@scope2/package2/version1/#file2_33778.js": "file2_content",
+        },
+      },
+    ),
+  },
+];
+
+runTests(lockfileTransformerTests);
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
new file mode 100644
index 000000000000..d36511dc7078
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/lockfileTransformer.test.ts
@@ -0,0 +1,366 @@
+import { runTests } from "./utils.ts";
+import { Fixture, Test, Vars } from "./types.d.ts";
+
+type LockfileTransformerFixture = {
+  inLockJsonContent: string;
+  outJsrJsonContent: string;
+  outNpmJsonContent: string;
+  outHttpsJsonContent: string;
+  outStdout?: string;
+  outStderr?: string;
+};
+
+function fixtureFrom(f: LockfileTransformerFixture): Fixture {
+  const bin = Deno.args[0]
+  if (!bin) {
+    throw new Error("test expects cli args[0]: binary to execute")
+  }
+
+  const vars: Vars = {
+    "in-path": "./first-deno.lock",
+    "out-path-jsr": "./jsr.json",
+    "out-path-npm": "./npm.json",
+    "out-path-https": "./https.json",
+  };
+
+  return {
+    inputs: {
+      args: [
+        bin,
+        "--in-path",
+        vars["in-path"],
+        "--out-path-jsr",
+        vars["out-path-jsr"],
+        "--out-path-npm",
+        vars["out-path-npm"],
+        "--out-path-https",
+        vars["out-path-https"],
+      ],
+      files: [{
+        path: vars["in-path"],
+        isReal: false,
+        content: f.inLockJsonContent,
+      }],
+    },
+    outputs: {
+      files: {
+        expected: [
+          {
+            path: vars["out-path-npm"],
+            isReal: false,
+            content: JSON.stringify(JSON.parse(f.outNpmJsonContent), null, 2),
+          },
+          {
+            path: vars["out-path-https"],
+            isReal: false,
+            content: JSON.stringify(JSON.parse(f.outHttpsJsonContent), null, 2),
+          },
+          {
+            path: vars["out-path-jsr"],
+            isReal: false,
+            content: JSON.stringify(JSON.parse(f.outJsrJsonContent), null, 2),
+          },
+        ],
+      },
+      console: {
+        expected: {
+          stderr: f.outStderr || "",
+          stdout: f.outStdout || "",
+        },
+      },
+    },
+  };
+}
+
+const lockfileTransformerTests: Array<Test> = [
+  {
+    name: "empty-lock",
+    fixture: fixtureFrom({
+      inLockJsonContent: `
+{
+  "version": "5"
+}`,
+      outJsrJsonContent: `[]`,
+      outNpmJsonContent: `[]`,
+      outHttpsJsonContent: `[]`,
+    }),
+  },
+  {
+    name: "unused-keys",
+    fixture: fixtureFrom({
+      inLockJsonContent: `
+{
+  "version": "5",
+  "other-keys-are-unused": "doesn't matter",
+  "also-unused": "doesn't matter"
+}`,
+      outJsrJsonContent: `[]`,
+      outNpmJsonContent: `[]`,
+      outHttpsJsonContent: `[]`,
+    }),
+  },
+  {
+    name: "check-lock-version",
+    fixture: fixtureFrom({
+      inLockJsonContent: `
+{
+  "version": "unknown"
+}`,
+      outJsrJsonContent: `[]`,
+      outNpmJsonContent: `[]`,
+      outHttpsJsonContent: `[]`,
+      outStderr: `
+      WARNING: using deno.lock with a version unknown by nixpkgs buildDenoPackage: "unknown"
+
+      The build might fail because of this.
+
+      Consider creating an issue in nixpkgs, if it there is not already one for that version.
+
+`,
+    }),
+  },
+  {
+    name: "just-jsr",
+    fixture: fixtureFrom({
+      inLockJsonContent: `
+{
+  "version": "5",
+  "jsr": {
+    "@scope/package@version1": {
+      "integrity": "hash1"
+    }
+  }
+}`,
+      outJsrJsonContent: `
+[
+  {
+    "url": "https://jsr.io/@scope/package/version1_meta.json",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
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
+      outNpmJsonContent: `[]`,
+      outHttpsJsonContent: `[]`,
+    }),
+  },
+
+  {
+    name: "just-https",
+    fixture: fixtureFrom({
+      inLockJsonContent: `
+{
+  "version": "5",
+  "remote": {
+    "https://url1.com/path": "hash1",
+    "https://esm.sh/package@version?target=esnext": "hash2",
+    "https://esm.sh/package@version": "hash3"
+  }
+}`,
+      outJsrJsonContent: `[]`,
+      outNpmJsonContent: `[]`,
+      outHttpsJsonContent: `
+[
+  {
+    "url": "https://url1.com/path",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "url1.com"
+    }
+  },
+  {
+    "url": "https://esm.sh/package@version?target=esnext",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "esm.sh",
+      "original_url": "https://esm.sh/package@version?target=esnext"
+    }
+  },
+  {
+    "url": "https://esm.sh/package@version?target=denonext",
+    "hash": "hash3",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "esm.sh",
+      "original_url": "https://esm.sh/package@version"
+    }
+  }
+]`,
+    }),
+  },
+  {
+    name: "just-npm",
+    fixture: fixtureFrom({
+      inLockJsonContent: `{
+  "version": "5",
+  "npm": {
+    "@scope/package@version1": {
+      "integrity": "hash1"
+    },
+    "package@version2": {
+      "integrity": "hash2"
+    }
+  }
+}`,
+      outJsrJsonContent: `[]`,
+      outNpmJsonContent: `
+[
+  {
+    "url": "https://registry.npmjs.org/@scope/package/-/package-version1.tgz",
+    "hash": "hash1",
+    "hashAlgo": "sha512",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "npm",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    }
+  },
+  {
+    "url": "https://registry.npmjs.org/package/-/package-version2.tgz",
+    "hash": "hash2",
+    "hashAlgo": "sha512",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "package@version2",
+        "registry": "npm",
+        "scope": null,
+        "name": "package",
+        "version": "version2",
+        "suffix": null
+      }
+    }
+  }
+]`,
+      outHttpsJsonContent: ` []`,
+    }),
+  },
+  {
+    name: "jsr+npm+https",
+    fixture: fixtureFrom({
+      inLockJsonContent: `{
+  "version": "5",
+  "jsr": {
+    "@scope/package@version1": {
+      "integrity": "hash1"
+    }
+  },
+  "npm": {
+    "@scope/package@version1": {
+      "integrity": "hash1"
+    },
+    "package@version2": {
+      "integrity": "hash2"
+    }
+  },
+  "remote": {
+    "https://url1.com/path": "hash1",
+    "https://esm.sh/package@version?target=esnext": "hash2",
+    "https://esm.sh/package@version": "hash3"
+  }
+}`,
+      outJsrJsonContent: `[
+  {
+    "url": "https://jsr.io/@scope/package/version1_meta.json",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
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
+      outNpmJsonContent: `[
+  {
+    "url": "https://registry.npmjs.org/@scope/package/-/package-version1.tgz",
+    "hash": "hash1",
+    "hashAlgo": "sha512",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "@scope/package@version1",
+        "registry": "npm",
+        "scope": "scope",
+        "name": "package",
+        "version": "version1",
+        "suffix": null
+      }
+    }
+  },
+  {
+    "url": "https://registry.npmjs.org/package/-/package-version2.tgz",
+    "hash": "hash2",
+    "hashAlgo": "sha512",
+    "meta": {
+      "registry": "npm",
+      "packageSpecifier": {
+        "fullString": "package@version2",
+        "registry": "npm",
+        "scope": null,
+        "name": "package",
+        "version": "version2",
+        "suffix": null
+      }
+    }
+  }
+]`,
+      outHttpsJsonContent: `
+[
+  {
+    "url": "https://url1.com/path",
+    "hash": "hash1",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "url1.com"
+    }
+  },
+  {
+    "url": "https://esm.sh/package@version?target=esnext",
+    "hash": "hash2",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "esm.sh",
+      "original_url": "https://esm.sh/package@version?target=esnext"
+    }
+  },
+  {
+    "url": "https://esm.sh/package@version?target=denonext",
+    "hash": "hash3",
+    "hashAlgo": "sha256",
+    "meta": {
+      "registry": "esm.sh",
+      "original_url": "https://esm.sh/package@version"
+    }
+  }
+]
+`,
+    }),
+  },
+];
+
+runTests(lockfileTransformerTests);
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
new file mode 100644
index 000000000000..16eee4165be5
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/types.d.ts
@@ -0,0 +1,36 @@
+export type Args = Array<string>;
+export type Vars = Record<string, string>;
+export type VirtualFile = {
+  path: string;
+  content: string;
+  isReal: boolean;
+};
+export type Console = {
+  stderr?: string;
+  stdout?: string;
+  code?: number;
+};
+export type Fixture = {
+  inputs: {
+    args: Args;
+    files: Array<VirtualFile>;
+  };
+  outputs: {
+    files: {
+      actual?: Array<VirtualFile>;
+      expected: Array<VirtualFile>;
+    };
+    console: {
+      actual?: Console;
+      expected: Console;
+    };
+  };
+};
+export type PreFn = () => Promise<(() => Promise<void>) | void>;
+export type Test = {
+  name: string;
+  fixture: Fixture;
+  preFn?: PreFn;
+};
+export type VirtualFS = Record<string, string>;
+export type NestedVirtualFS = Record<string, VirtualFS>;
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
new file mode 100644
index 000000000000..c329c537b751
--- /dev/null
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/src/utils.ts
@@ -0,0 +1,211 @@
+import { Args, Fixture, Test, VirtualFile } from "./types.d.ts";
+
+export const globalPathPrefix = "./testFolder";
+
+export const enc = new TextEncoder();
+export const dec = new TextDecoder();
+
+export async function virtualFileToFs(f: VirtualFile) {
+  if (f.isReal) {
+    return;
+  }
+  const splits = f.path.split("/");
+  if (splits.length > 1) {
+    const basePath = splits.slice(0, -1).join("/");
+    await Deno.mkdir(basePath, { recursive: true });
+  }
+  await Deno.writeFile(
+    f.path,
+    enc.encode(f.content),
+  );
+}
+
+async function fsToVirtualFile(path: string): Promise<VirtualFile> {
+  return {
+    path,
+    content: dec.decode(
+      await Deno.readFile(path),
+    ),
+    isReal: true,
+  };
+}
+
+export function argsToCommand(args: Args, restOptions?: any): Deno.Command {
+  return new Deno.Command(args[0], {
+    args: args.slice(1),
+    ...restOptions,
+  });
+}
+
+async function argsToPipe(
+  ...argss: Args[]
+): Promise<{ statuses: Deno.CommandStatus[]; output: Deno.CommandOutput }> {
+  if (argss.length < 2) {
+    throw "to few commands";
+  }
+
+  const cmds = argss.map((args) =>
+    argsToCommand(args, {
+      stdin: "piped",
+      stdout: "piped",
+    })
+  );
+
+  const processes = cmds.map((cmd) => cmd.spawn());
+  processes.forEach((p, i, arr) => {
+    if (i >= (arr.length - 1)) {
+      return;
+    }
+    p.stdout.pipeTo(arr[i + 1].stdin);
+  });
+
+  processes[0].stdin?.close();
+
+  return {
+    statuses: await Promise.all(processes.map(async (p) => {
+      return await p.status;
+    })),
+    output: await processes.at(-1)!.output(),
+  };
+}
+
+function deepEquals(a: any, b: any, visited = new WeakMap()): boolean {
+  // Handle identical values (including NaN)
+  if (Object.is(a, b)) return true;
+
+  // Handle null or primitive types
+  if (
+    typeof a !== "object" || a === null || typeof b !== "object" || b === null
+  ) {
+    return false;
+  }
+
+  // Prevent infinite recursion on circular refs
+  if (visited.has(a)) {
+    return visited.get(a) === b;
+  }
+  visited.set(a, b);
+
+  // Handle Arrays
+  if (Array.isArray(a)) {
+    if (!Array.isArray(b) || a.length !== b.length) return false;
+    return a.every((val, i) => deepEquals(val, b[i], visited));
+  }
+
+  // Handle general objects
+  const keysA = Object.keys(a);
+  const keysB = Object.keys(b);
+  if (keysA.length !== keysB.length) return false;
+  for (const key of keysA) {
+    if (!Object.prototype.hasOwnProperty.call(b, key)) return false;
+    if (!deepEquals(a[key], b[key], visited)) return false;
+  }
+
+  return true;
+}
+
+async function fancyDiff(actual: VirtualFile, expected: VirtualFile) {
+  if (actual.path === expected.path) {
+    expected.path += ".expected";
+  }
+  await virtualFileToFs(actual);
+  await virtualFileToFs(expected);
+  const { output: { stdout }, statuses } = await argsToPipe([
+    "diff",
+    "-u",
+    actual.path,
+    expected.path,
+  ], ["diff-so-fancy"]);
+  if (statuses.some((v) => v.code > 0)) {
+    console.log(dec.decode(stdout));
+    assertEq(statuses[0].code, 0, "diff exited with non-zero");
+  }
+}
+
+export function assertEq(a: any, b: any, msg?: string) {
+  if (!deepEquals(a, b)) {
+    const aString = typeof a === "object" ? JSON.stringify(a, null, 2) : a;
+    const bString = typeof b === "object" ? JSON.stringify(b, null, 2) : b;
+    const _msg = `Assertion failed:
+"${aString}"
+  ===
+"${bString}"
+`;
+    throw new Error(_msg + (msg || ""));
+  }
+}
+
+async function runTest(
+  f: Fixture,
+  preFn?: () => Promise<(() => Promise<void>) | void>,
+) {
+  try {
+    await Deno.remove("testFolder", { recursive: true });
+  } catch (e) {
+  }
+  await Deno.mkdir("testFolder", { recursive: true });
+  Deno.chdir("testFolder");
+  let cleanupFn: (() => Promise<void>) | void = async () => {};
+  if (preFn !== undefined) {
+    cleanupFn = await preFn();
+  }
+
+  try {
+    await Promise.all(f.inputs.files.map(virtualFileToFs));
+
+    const command = argsToCommand(f.inputs.args);
+    const { code, stdout, stderr } = await command.output();
+    f.outputs.console.actual = {
+      stderr: dec.decode(stderr),
+      stdout: dec.decode(stdout),
+      code: Number(code),
+    };
+
+    console.log(f.outputs.console.actual!.stderr);
+    console.log(f.outputs.console.actual!.stdout);
+
+    if (f.outputs.console.expected.stderr !== undefined) {
+      assertEq(
+        f.outputs.console.actual.stderr,
+        f.outputs.console.expected.stderr,
+      );
+    }
+    if (f.outputs.console.expected.stdout !== undefined) {
+      assertEq(
+        f.outputs.console.actual.stdout,
+        f.outputs.console.expected.stdout,
+      );
+    }
+    if (f.outputs.console.expected.code !== undefined) {
+      assertEq(
+        f.outputs.console.actual.code,
+        f.outputs.console.expected.code,
+      );
+    }
+
+    f.outputs.files.actual = await Promise.all(
+      f.outputs.files.expected.map(async (f) => await fsToVirtualFile(f.path)),
+    );
+
+    await Promise.all(f.outputs.files.expected.map(async (expected, i) => {
+      const actual = f.outputs.files.actual![i];
+      await fancyDiff(actual, expected);
+    }));
+  } finally {
+    if (cleanupFn) {
+      await cleanupFn();
+    }
+    Deno.chdir("..");
+  }
+}
+
+export function runTests(
+  tests: Test[],
+) {
+  tests.forEach((test) => {
+    Deno.test({
+      name: test.name,
+      fn: async () => await runTest(test.fixture, test.preFn),
+    });
+  });
+}
diff --git a/pkgs/test/build-deno-package/integration-tests/.gitignore b/pkgs/test/build-deno-package/integration-tests/.gitignore
deleted file mode 100644
index 5942ea3a153e..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/.gitignore
+++ /dev/null
@@ -1 +0,0 @@
-.deno/
diff --git a/pkgs/test/build-deno-package/integration-tests/default.nix b/pkgs/test/build-deno-package/integration-tests/default.nix
deleted file mode 100644
index 752d33e3bcc0..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetch-deno-deps-scripts,
-  deno,
-  diff-so-fancy,
-  static-web-server,
-}:
-let
-  denoJson = builtins.fromJSON (builtins.readFile ./deno.json);
-in
-{
-  test-fetch-deno-deps-scripts = stdenvNoCC.mkDerivation {
-    pname = denoJson.name;
-    inherit (denoJson) version;
-    DENO_DIR = "./.deno";
-    src = lib.fileset.toSource {
-      root = ./.;
-      fileset = lib.fileset.unions [
-        ./src
-        ./deno.json
-      ];
-    };
-    buildPhase = ''
-      deno test --allow-all ./src/lockfileTransformer.test.ts -- lockfile-transformer
-      deno test --allow-all ./src/fetcher.test.ts -- single-fod-fetcher
-      deno test --allow-all ./src/fileStructureTransformerNpm.test.ts -- file-structure-transformer-npm
-      deno test --allow-all ./src/fileStructureTransformerVendor.test.ts -- file-structure-transformer-vendor
-      touch $out
-    '';
-    nativeBuildInputs = [
-      deno
-      fetch-deno-deps-scripts.deno
-      fetch-deno-deps-scripts.rust
-      diff-so-fancy
-      static-web-server
-    ];
-  };
-}
diff --git a/pkgs/test/build-deno-package/integration-tests/deno.json b/pkgs/test/build-deno-package/integration-tests/deno.json
deleted file mode 100644
index 85f049bb19f9..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/deno.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "name": "test-deno-deps-scripts",
-  "exports": "",
-  "version": "0.1.0"
-}
diff --git a/pkgs/test/build-deno-package/integration-tests/readme.md b/pkgs/test/build-deno-package/integration-tests/readme.md
deleted file mode 100644
index 45273e7afcb9..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/readme.md
+++ /dev/null
@@ -1,42 +0,0 @@
-# Integration Tests
-
-These tests are supposed to check the individual steps of the fetcher and the builder
-1. (Lockfile transformer) deno lockfile to common lockfile format
-2. (fetcher) common lockfile format, used to fetch packages, and produces common lockfile format with filled in paths
-3. (file transformer) common lockfile format with filled in paths and fetched packages at those paths
-are transformed to the directory structure that deno can consume
-
-## Design Constrains
-
-The tests were consciously not written as unit test,
-tightly coupled to the language that the individual scripts are written in.
-
-Instead, they are written as integration tests, which
-- don't care about the scripts language (other than how they are executed)
-- treat the scripts as black boxes
-- use the actual file system, and avoid the need for file system abstraction in the scripts.
-Those abstractions would create tight coupling to the language again.
-- use fixtures (`(input, expected output) pairs`) to check, whether the scripts are doing what they are supposed to
-- don't have fixture files directly on disk an commit them to git, instead have them in code and realize them when needed at test runtime
-
-Also, to be fully reproducible, since the tests are written with deno,
-and can't use the very deno build helper they try to test (chicken egg problem),
-they can't use any external imports.
-
-## Test Design
-
-A test looks roughly like this:
-
-Inputs:
-- Array of (virtual) input files
-- Array of expected (virtual) output files
-
-Functionality:
-- ensure input files are realized on disk
-- run the script to be tested and feed it the input files, using CLI args
-- (for the fetching step) use a mock server to serve files from the inputs
-- read the output files of the script and compare them to the expected outputs
-- to make the test output actually useful, it uses a fancy diff package
-
-Outputs:
-- Either Success, or Failure with a fancy diff, what files were not as expected
diff --git a/pkgs/test/build-deno-package/integration-tests/shell.nix b/pkgs/test/build-deno-package/integration-tests/shell.nix
deleted file mode 100644
index b651b0a73080..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/shell.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-let
-  inherit (import ../../../../default.nix { }) pkgs;
-
-in
-pkgs.mkShell {
-  buildInputs = with pkgs; [
-    deno
-    diff-so-fancy
-    static-web-server
-  ];
-
-  DENO_DIR = "./.deno";
-  shellHook = '''';
-}
diff --git a/pkgs/test/build-deno-package/integration-tests/src/fetcher.test.ts b/pkgs/test/build-deno-package/integration-tests/src/fetcher.test.ts
deleted file mode 100644
index 0bb655f30e7e..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/src/fetcher.test.ts
+++ /dev/null
@@ -1,1223 +0,0 @@
-import { argsToCommand, assertEq, dec, runTests } from "./utils.ts";
-import { Fixture, PreFn, Test, Vars, VirtualFS } from "./types.d.ts";
-
-type FetcherFixture = {
-  inJsrJsonContent: string;
-  inNpmJsonContent: string;
-  inHttpsJsonContent: string;
-  inServerFS: VirtualFS;
-  outVendoredJsonContent: string;
-  outNpmJsonContent: string;
-  outFetchedFilesFS: VirtualFS;
-  outStdout?: string;
-  outStderr?: string;
-};
-
-type ServerConfig = {
-  host: string;
-  port: string;
-  root: string;
-};
-
-function startMockServer(
-  serverConfig: ServerConfig,
-): PreFn {
-  return async () => {
-    await Deno.mkdir(serverConfig.root, { recursive: true });
-    const command = argsToCommand([
-      "static-web-server",
-      "--host",
-      serverConfig.host,
-      "--port",
-      serverConfig.port,
-      "--root",
-      serverConfig.root,
-    ], { stdout: "piped", stderr: "piped", stdin: "piped" });
-    console.log("starting server");
-    const p = command.spawn();
-    p.stdin.close();
-    const cleanupFn = async () => {
-      console.log("cleanup server");
-      p.kill();
-
-      const { code, stdout, stderr } = await p.output();
-      console.log(dec.decode(stdout));
-      console.log(dec.decode(stderr));
-      // assertEq(code, 0);
-
-      console.log("cleanup server done");
-    };
-    return cleanupFn;
-  };
-}
-
-const serverConfig = {
-  host: "127.0.0.1",
-  port: "8080",
-  root: "./serve",
-};
-
-const PLACEHOLDER = "$DOMAIN$";
-
-function fixtureFrom(f: FetcherFixture): { fixture: Fixture; preFn: PreFn } {
-  return {
-    fixture: _fixtureFrom(f, serverConfig),
-    preFn: startMockServer(serverConfig),
-  };
-}
-
-function checkOutFetchedFilesFs(f: FetcherFixture) {
-  function getOutPaths(jsonContent: string): Array<string> {
-    return (JSON.parse(jsonContent) as Array<any>).map((e: any) =>
-      e.outPath as string
-    );
-  }
-  const fetchedFilesFsExpected = [
-    ...getOutPaths(f.outNpmJsonContent),
-    ...getOutPaths(f.outVendoredJsonContent),
-  ].sort();
-  const fetchedFilesFsFromFixture = Object.keys(f.outFetchedFilesFS).sort();
-  assertEq(
-    fetchedFilesFsExpected,
-    fetchedFilesFsFromFixture,
-    "outFetchedFilesFS specified in fixture, do not equal outPaths in outVendoredJsonContent and outNpmJsonContent",
-  );
-}
-
-function replacePlaceholder(
-  f: FetcherFixture,
-  domain: string,
-): Omit<FetcherFixture, "inServerFS" | "outFetchedFilesFS"> {
-  function doReplace(s: string): string {
-    return s.replaceAll(PLACEHOLDER, domain);
-  }
-
-  return {
-    inJsrJsonContent: doReplace(f.inJsrJsonContent),
-    inNpmJsonContent: doReplace(f.inNpmJsonContent),
-    inHttpsJsonContent: doReplace(f.inHttpsJsonContent),
-    outVendoredJsonContent: doReplace(f.outVendoredJsonContent),
-    outNpmJsonContent: doReplace(f.outNpmJsonContent),
-    outStdout: doReplace(f.outStdout || ""),
-    outStderr: doReplace(f.outStderr || ""),
-  };
-}
-
-function _fixtureFrom(f: FetcherFixture, serverConfig: ServerConfig): Fixture {
-  const bin = Deno.args[0];
-  if (!bin) {
-    throw new Error("test expects cli args[0]: binary to execute");
-  }
-
-  const actualDomain = `http://${serverConfig.host}:${serverConfig.port}`;
-
-  const vars: Vars = {
-    "in-path-jsr": "./jsr.json",
-    "in-path-npm": "./npm.json",
-    "in-path-https": "./https.json",
-    "in-jsr-registry-url": actualDomain,
-    "out-path-vendored": "./vendor.json",
-    "out-path-npm": "./npm.json",
-    "out-path-prefix": "./out",
-  };
-
-  checkOutFetchedFilesFs(f);
-
-  const {
-    inJsrJsonContent,
-    inNpmJsonContent,
-    inHttpsJsonContent,
-    outVendoredJsonContent,
-    outNpmJsonContent,
-    outStdout,
-    outStderr,
-  } = replacePlaceholder(f, actualDomain);
-
-  return {
-    inputs: {
-      args: [
-        bin,
-        "--in-path-jsr",
-        vars["in-path-jsr"],
-        "--in-path-npm",
-        vars["in-path-npm"],
-        "--in-path-https",
-        vars["in-path-https"],
-        "--in-jsr-registry-url",
-        vars["in-jsr-registry-url"],
-        "--out-path-vendored",
-        vars["out-path-vendored"],
-        "--out-path-npm",
-        vars["out-path-npm"],
-        "--out-path-prefix",
-        vars["out-path-prefix"],
-      ],
-      files: [
-        {
-          path: vars["in-path-jsr"],
-          isReal: false,
-          content: inJsrJsonContent,
-        },
-        {
-          path: vars["in-path-npm"],
-          isReal: false,
-          content: inNpmJsonContent,
-        },
-        {
-          path: vars["in-path-https"],
-          isReal: false,
-          content: inHttpsJsonContent,
-        },
-        ...Object.entries(f.inServerFS).map(([path, content]) => ({
-          path: `${serverConfig.root}/${path}`,
-          isReal: false,
-          content,
-        })),
-      ],
-    },
-    outputs: {
-      files: {
-        expected: [
-          {
-            path: `${vars["out-path-prefix"]}/${vars["out-path-npm"]}`,
-            isReal: false,
-            content: JSON.stringify(JSON.parse(outNpmJsonContent), null, 2),
-          },
-          {
-            path: `${vars["out-path-prefix"]}/${vars["out-path-vendored"]}`,
-            isReal: false,
-            content: JSON.stringify(
-              JSON.parse(outVendoredJsonContent),
-              null,
-              2,
-            ),
-          },
-          ...Object.entries(f.outFetchedFilesFS).map(([path, content]) => ({
-            path: `${vars["out-path-prefix"]}/${path}`,
-            isReal: false,
-            content,
-          })),
-        ],
-      },
-      console: {
-        expected: {
-          stderr: outStderr || "",
-        },
-      },
-    },
-  };
-}
-
-const lockfileTransformerTests: Array<Test> = [
-  {
-    name: "empty",
-    ...fixtureFrom({
-      inJsrJsonContent: `[]`,
-      inNpmJsonContent: `[]`,
-      inHttpsJsonContent: `[]`,
-      inServerFS: {},
-      outVendoredJsonContent: `[]`,
-      outNpmJsonContent: `[]`,
-      outFetchedFilesFS: {},
-    }),
-  },
-
-  {
-    name: "https_normal",
-    ...fixtureFrom({
-      inJsrJsonContent: `[]`,
-      inNpmJsonContent: `[]`,
-      inHttpsJsonContent: `[
-{
-  "url": "${PLACEHOLDER}/file1",
-  "hash": "hash1",
-  "hashAlgo": "sha256",
-  "meta": {
-    "registry": "${PLACEHOLDER}"
-  }
-}
-]`,
-      inServerFS: { "file1": "file1_content" },
-      outVendoredJsonContent: `
-[
-  {
-    "url": "${PLACEHOLDER}/file1",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "${PLACEHOLDER}"
-    },
-    "outPath": "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  }
-]`,
-      outNpmJsonContent: `[]`,
-      outFetchedFilesFS: {
-        "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=": "file1_content",
-      },
-    }),
-  },
-
-  {
-    name: "https_original_url_override",
-    ...fixtureFrom({
-      inJsrJsonContent: `[]`,
-      inNpmJsonContent: `[]`,
-      inHttpsJsonContent: `[
-{
-  "url": "${PLACEHOLDER}/file2",
-  "hash": "hash2",
-  "hashAlgo": "sha256",
-  "meta": {
-    "registry": "${PLACEHOLDER}",
-    "original_url": "original_url"
-  }
-}
-]`,
-      inServerFS: { "file2": "file2_content" },
-      outVendoredJsonContent: `
-[
-  {
-    "url": "original_url",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "${PLACEHOLDER}",
-      "original_url": "original_url"
-    },
-    "outPath": "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  }
-]`,
-      outNpmJsonContent: `[]`,
-      outFetchedFilesFS: {
-        "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=": "file2_content",
-      },
-    }),
-  },
-
-  {
-    name: "npm_normal",
-    ...fixtureFrom({
-      inJsrJsonContent: `[]`,
-      inNpmJsonContent: `[
-  {
-    "url": "${PLACEHOLDER}/file1",
-    "hash": "hash1",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version1",
-        "registry": "npm",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope2/package2@version2",
-        "registry": "npm",
-        "scope": "scope2",
-        "name": "package2",
-        "version": "version2",
-        "suffix": null
-      }
-    }
-  }
-      ]`,
-      inHttpsJsonContent: `[]`,
-      inServerFS: { "file1": "file1_content", "file2": "file2_content" },
-      outVendoredJsonContent: `[]`,
-      outNpmJsonContent: `
-[
-  {
-    "url": "${PLACEHOLDER}/file1",
-    "hash": "hash1",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version1",
-        "registry": "npm",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope2/package2@version2",
-        "registry": "npm",
-        "scope": "scope2",
-        "name": "package2",
-        "version": "version2",
-        "suffix": null
-      }
-    },
-    "outPath": "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "@scope1/package1/registry.json",
-    "hash": "",
-    "hashAlgo": "sha256",
-    "outPath": "HJfXafivJOS+C7ZOGAXXpmYtUa86mstKBwPeYkjunEE=",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version1",
-        "registry": "npm",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  },
-  {
-    "url": "@scope2/package2/registry.json",
-    "hash": "",
-    "hashAlgo": "sha256",
-    "outPath": "zJgDfa3MO3f2+wwqhxdbP130NF+Yb52EaaLJTbCQhjY=",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope2/package2@version2",
-        "registry": "npm",
-        "scope": "scope2",
-        "name": "package2",
-        "version": "version2",
-        "suffix": null
-      }
-    }
-  }
-]
-      `,
-      outFetchedFilesFS: {
-        "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=": "file1_content",
-        "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=": "file2_content",
-        "HJfXafivJOS+C7ZOGAXXpmYtUa86mstKBwPeYkjunEE=": `{
-  "name": "package1",
-  "dist-tags": {},
-  "_deno.etag": "",
-  "versions": {
-    "version1": {
-      "version": "version1",
-      "dist": {
-        "tarball": ""
-      },
-      "bin": {}
-    }
-  }
-}`,
-        "zJgDfa3MO3f2+wwqhxdbP130NF+Yb52EaaLJTbCQhjY=": `{
-  "name": "package2",
-  "dist-tags": {},
-  "_deno.etag": "",
-  "versions": {
-    "version2": {
-      "version": "version2",
-      "dist": {
-        "tarball": ""
-      },
-      "bin": {}
-    }
-  }
-}`,
-      },
-    }),
-  },
-
-  {
-    name: "npm_same_name_different_version",
-    ...fixtureFrom({
-      inJsrJsonContent: `[]`,
-      inNpmJsonContent: `[
-  {
-    "url": "${PLACEHOLDER}/file1",
-    "hash": "hash1",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version1",
-        "registry": "npm",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version2",
-        "registry": "npm",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version2",
-        "suffix": null
-      }
-    }
-  }
-      ]`,
-      inHttpsJsonContent: `[]`,
-      inServerFS: { "file1": "file1_content", "file2": "file2_content" },
-      outVendoredJsonContent: `[]`,
-      outNpmJsonContent: `
-[
-  {
-    "url": "${PLACEHOLDER}/file1",
-    "hash": "hash1",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version1",
-        "registry": "npm",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version2",
-        "registry": "npm",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version2",
-        "suffix": null
-      }
-    },
-    "outPath": "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "@scope1/package1/registry.json",
-    "hash": "",
-    "hashAlgo": "sha256",
-    "outPath": "HJfXafivJOS+C7ZOGAXXpmYtUa86mstKBwPeYkjunEE=",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version1",
-        "registry": "npm",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version1",
-        "suffix": null
-      },
-      "otherPackageSpecifiers": [
-        {
-          "fullString": "@scope1/package1@version2",
-          "registry": "npm",
-          "scope": "scope1",
-          "name": "package1",
-          "version": "version2",
-          "suffix": null
-        }
-      ]
-    }
-  }
-]`,
-      outFetchedFilesFS: {
-        "aJ71c5fp_Oq5mI1LF6wBuBGlKg4NzKuOGytcD4AyoXM=": "file1_content",
-        "v55BTm_wEitCZMJtQR2BhQurtNCyT9TwuZBTh5RLKTI=": "file2_content",
-        "HJfXafivJOS+C7ZOGAXXpmYtUa86mstKBwPeYkjunEE=": `{
-  "name": "package1",
-  "dist-tags": {},
-  "_deno.etag": "",
-  "versions": {
-    "version1": {
-      "version": "version1",
-      "dist": {
-        "tarball": ""
-      },
-      "bin": {}
-    },
-    "version2": {
-      "version": "version2",
-      "dist": {
-        "tarball": ""
-      },
-      "bin": {}
-    }
-  }
-}`,
-      },
-    }),
-  },
-
-  {
-    name: "jsr_normal",
-    ...fixtureFrom({
-      inJsrJsonContent: `[
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      inNpmJsonContent: `[]`,
-      inHttpsJsonContent: `[]`,
-      inServerFS: {
-        "@scope/package/version1_meta.json": `{
-  "manifest": {
-    "/file2": { "size": 1, "checksum": "hash2" }
-  },
-  "moduleGraph1": {
-    "/file2": {}
-  },
-  "exports": {
-    ".": "./file2"
-  }
-}`,
-        "@scope/package/version1/file2": "file2_content",
-      },
-      outVendoredJsonContent: `
-[
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=",
-    "headers": {
-      "content-type": "application/json"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "ZS2orl8MomYoRTcvFcGUK8cR3iQqWPpFbe3X2n5JIJQ=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/meta.json",
-    "hash": "",
-    "hashAlgo": "sha256",
-    "outPath": "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      outNpmJsonContent: `[]`,
-      outFetchedFilesFS: {
-        "ZS2orl8MomYoRTcvFcGUK8cR3iQqWPpFbe3X2n5JIJQ=": "file2_content",
-        "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=": `{
-  "name": "package",
-  "scope": "scope",
-  "latest": "version1",
-  "versions": {
-    "version1": {}
-  }
-}`,
-        "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=": `{
-  "manifest": {
-    "/file2": { "size": 1, "checksum": "hash2" }
-  },
-  "moduleGraph1": {
-    "/file2": {}
-  },
-  "exports": {
-    ".": "./file2"
-  }
-}`,
-      },
-    }),
-  },
-
-  {
-    name: "jsr_same_name_different_version",
-    ...fixtureFrom({
-      inJsrJsonContent: `[
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version2_meta.json",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version2",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version2",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      inNpmJsonContent: `[]`,
-      inHttpsJsonContent: `[]`,
-      inServerFS: {
-        "@scope/package/version1_meta.json": `{
-  "manifest": {
-    "/file1": { "size": 1, "checksum": "hash2" }
-  },
-  "moduleGraph1": {
-    "/file1": {}
-  },
-  "exports": {
-    ".": "./file1"
-  }
-}`,
-        "@scope/package/version2_meta.json": `{
-  "manifest": {
-    "/file2": { "size": 1, "checksum": "hash2" }
-  },
-  "moduleGraph1": {
-    "/file2": {}
-  },
-  "exports": {
-    ".": "./file2"
-  }
-}`,
-        "@scope/package/version1/file1": "file1_content",
-        "@scope/package/version2/file2": "file2_content",
-      },
-      outVendoredJsonContent: `
-[
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=",
-    "headers": {
-      "content-type": "application/json"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1/file1",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "e0_ikqYUmXwwhLQX9Knb8udGb06OtTa2aj70CfVldR0=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version2_meta.json",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version2",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version2",
-        "suffix": null
-      }
-    },
-    "outPath": "KQ5N5yM__YJBNzLFQdW_5QAD0gjbxac+y2HoBs6o0Ng=",
-    "headers": {
-      "content-type": "application/json"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version2/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version2",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version2",
-        "suffix": null
-      }
-    },
-    "outPath": "j0KcQTwaVwucALJk02QJBawei0tpH4IPEPjaKt37g+o=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/meta.json",
-    "hash": "",
-    "hashAlgo": "sha256",
-    "outPath": "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      },
-      "otherPackageSpecifiers": [
-        {
-          "fullString": "@scope/package@version2",
-          "registry": "jsr",
-          "scope": "scope",
-          "name": "package",
-          "version": "version2",
-          "suffix": null
-        }
-      ]
-    }
-  }
-]`,
-      outNpmJsonContent: `[]`,
-      outFetchedFilesFS: {
-        "KQ5N5yM__YJBNzLFQdW_5QAD0gjbxac+y2HoBs6o0Ng=": `{
-  "manifest": {
-    "/file2": { "size": 1, "checksum": "hash2" }
-  },
-  "moduleGraph1": {
-    "/file2": {}
-  },
-  "exports": {
-    ".": "./file2"
-  }
-}`,
-        "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=": `{
-  "name": "package",
-  "scope": "scope",
-  "latest": "version1",
-  "versions": {
-    "version1": {},
-    "version2": {}
-  }
-}`,
-        "e0_ikqYUmXwwhLQX9Knb8udGb06OtTa2aj70CfVldR0=": `file1_content`,
-        "j0KcQTwaVwucALJk02QJBawei0tpH4IPEPjaKt37g+o=": `file2_content`,
-        "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=": `{
-  "manifest": {
-    "/file1": { "size": 1, "checksum": "hash2" }
-  },
-  "moduleGraph1": {
-    "/file1": {}
-  },
-  "exports": {
-    ".": "./file1"
-  }
-}`,
-      },
-    }),
-  },
-
-  {
-    name: "jsr_module_graphs",
-    ...fixtureFrom({
-      inJsrJsonContent: `[
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      inNpmJsonContent: `[]`,
-      inHttpsJsonContent: `[]`,
-      inServerFS: {
-        "@scope/package/version1_meta.json": `{
-  "manifest": {
-    "/file1": { "size": 1, "checksum": "hash1" },
-    "/file2": { "size": 1, "checksum": "hash2" },
-    "/file3": { "size": 1, "checksum": "hash3" },
-    "/file4": { "size": 1, "checksum": "hash4" },
-    "/dir1/file1_1": { "size": 1, "checksum": "hash1_1" },
-    "/dir1/dir2/file2_1": { "size": 1, "checksum": "hash2_1" }
-  },
-  "moduleGraph2": {
-    "/file1": {
-      "dependencies": [
-        {
-          "type": "static",
-          "specifier": "./file2"
-        },
-        {
-          "type": "dynamic",
-          "argument": "./file3"
-        },
-        {
-          "type": "dynamic",
-          "argument": "npm:this_should_be_skipped@version"
-        }
-      ]
-    },
-    "/dir1/file1_1": {
-      "dependencies": [
-        {
-          "type": "static",
-          "specifier": "./dir2/file2_1"
-        },
-        {
-          "type": "static",
-          "specifier": "../file1"
-        }
-      ]
-    }
-  },
-  "exports": {
-    ".": "./file1",
-    "./file10": "./file4"
-  }
-}`,
-        "@scope/package/version1/file1": "file1_content",
-        "@scope/package/version1/file2": "file2_content",
-        "@scope/package/version1/file3": "file3_content",
-        "@scope/package/version1/file4": "file4_content",
-        "@scope/package/version1/dir1/file1_1": "file1_1_content",
-        "@scope/package/version1/dir1/dir2/file2_1": "file2_1_content",
-      },
-      outVendoredJsonContent: `[
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=",
-    "headers": {
-      "content-type": "application/json"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1/file1",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "e0_ikqYUmXwwhLQX9Knb8udGb06OtTa2aj70CfVldR0=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1/dir1/file1_1",
-    "hash": "hash1_1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "0wgrfnzfenzwHYPAwZSBVqh0rq3XRzDS4g96uMfmYAM=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1/file4",
-    "hash": "hash4",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "cmcw_vUVuY6L_EF2yyTjJoxH4L8R8LJNnRUccBbwkKg=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "ZS2orl8MomYoRTcvFcGUK8cR3iQqWPpFbe3X2n5JIJQ=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1/file3",
-    "hash": "hash3",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "JE2zACDz1Is1AFnxriQq+SXIDOoxb34Ri97EnWECfR8=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/version1/dir1/dir2/file2_1",
-    "hash": "hash2_1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "umK2ZgwajOgbColbdZe8DkUwB1GO0xT6DemFRluvwD0=",
-    "headers": {
-      "content-type": "application/octet-stream"
-    }
-  },
-  {
-    "url": "${PLACEHOLDER}/@scope/package/meta.json",
-    "hash": "",
-    "hashAlgo": "sha256",
-    "outPath": "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      outNpmJsonContent: `[]`,
-      outFetchedFilesFS: {
-        "e0_ikqYUmXwwhLQX9Knb8udGb06OtTa2aj70CfVldR0=": `file1_content`,
-        "ZS2orl8MomYoRTcvFcGUK8cR3iQqWPpFbe3X2n5JIJQ=": `file2_content`,
-        "JE2zACDz1Is1AFnxriQq+SXIDOoxb34Ri97EnWECfR8=": `file3_content`,
-        "cmcw_vUVuY6L_EF2yyTjJoxH4L8R8LJNnRUccBbwkKg=": `file4_content`,
-        "0wgrfnzfenzwHYPAwZSBVqh0rq3XRzDS4g96uMfmYAM=": `file1_1_content`,
-        "umK2ZgwajOgbColbdZe8DkUwB1GO0xT6DemFRluvwD0=": `file2_1_content`,
-        "p9wCwr_piQ1Pg8bTBrhWua5JHdpQJZtcQKdMDG1F+Sc=": `{
-  "manifest": {
-    "/file1": { "size": 1, "checksum": "hash1" },
-    "/file2": { "size": 1, "checksum": "hash2" },
-    "/file3": { "size": 1, "checksum": "hash3" },
-    "/file4": { "size": 1, "checksum": "hash4" },
-    "/dir1/file1_1": { "size": 1, "checksum": "hash1_1" },
-    "/dir1/dir2/file2_1": { "size": 1, "checksum": "hash2_1" }
-  },
-  "moduleGraph2": {
-    "/file1": {
-      "dependencies": [
-        {
-          "type": "static",
-          "specifier": "./file2"
-        },
-        {
-          "type": "dynamic",
-          "argument": "./file3"
-        },
-        {
-          "type": "dynamic",
-          "argument": "npm:this_should_be_skipped@version"
-        }
-      ]
-    },
-    "/dir1/file1_1": {
-      "dependencies": [
-        {
-          "type": "static",
-          "specifier": "./dir2/file2_1"
-        },
-        {
-          "type": "static",
-          "specifier": "../file1"
-        }
-      ]
-    }
-  },
-  "exports": {
-    ".": "./file1",
-    "./file10": "./file4"
-  }
-}`,
-        "ZW_ALaNedyI3BN82yJBBmegi3i8hAtAwi2upi6efSPw=": `{
-  "name": "package",
-  "scope": "scope",
-  "latest": "version1",
-  "versions": {
-    "version1": {}
-  }
-}`,
-      },
-    }),
-  },
-];
-
-runTests(lockfileTransformerTests);
diff --git a/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerNpm.test.ts b/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerNpm.test.ts
deleted file mode 100644
index f2cd137bf5ee..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerNpm.test.ts
+++ /dev/null
@@ -1,275 +0,0 @@
-import {
-  argsToCommand,
-  assertEq,
-  dec,
-  runTests,
-  virtualFileToFs,
-} from "./utils.ts";
-import {
-  Fixture,
-  NestedVirtualFS,
-  PreFn,
-  Test,
-  Vars,
-  VirtualFile,
-  VirtualFS,
-} from "./types.d.ts";
-
-type FileStructureTransformerFixture = {
-  inNpmJsonContent: string;
-  inFetchedFilesFS: NestedVirtualFS;
-  inRegistryJsonFilesFS: VirtualFS;
-  outTransformedFilesFS: VirtualFS;
-  outStdout?: string;
-  outStderr?: string;
-};
-
-async function toArchive(
-  outPath: string,
-  fs: VirtualFS,
-) {
-  const files = Object.entries(fs).map(([path, content]) => ({
-    path: `./${path}`,
-    isReal: false,
-    content,
-  }));
-  await Promise.all(files.map(virtualFileToFs));
-
-  // mimic how `npm pack` creates archives
-  const command = argsToCommand([
-    "tar",
-    "-czf",
-    outPath,
-    "--transform",
-    "s,^,package/,",
-    ...files.map((v) => v.path),
-  ]);
-  const { code, stdout, stderr } = await command.output();
-  if (code !== 0) {
-    console.log(dec.decode(stdout));
-    console.log(dec.decode(stderr));
-  }
-  assertEq(code, 0, "archiving failed");
-}
-
-function createArchives(f: FileStructureTransformerFixture): PreFn {
-  return async () => {
-    await Promise.all(
-      Object.entries(f.inFetchedFilesFS).map(([path, archiveFS]) =>
-        toArchive(path, archiveFS)
-      ),
-    );
-  };
-}
-
-function fixtureFrom(
-  f: FileStructureTransformerFixture,
-): { fixture: Fixture; preFn: PreFn } {
-  return {
-    fixture: _fixtureFrom(f),
-    preFn: createArchives(f),
-  };
-}
-
-function checkFilesFs(f: FileStructureTransformerFixture) {
-  function getOutPaths(jsonContent: string): Array<string> {
-    return (JSON.parse(jsonContent) as Array<any>).map((e: any) =>
-      e.outPath as string
-    );
-  }
-  const inFilesExpected = [
-    ...getOutPaths(f.inNpmJsonContent),
-  ].sort();
-
-  const inFilesActual =
-    [
-      ...Object.keys(f.inFetchedFilesFS),
-      ...Object.keys(f.inRegistryJsonFilesFS),
-    ].sort()
-
-  assertEq(
-    inFilesExpected,
-    inFilesActual,
-    "outPaths in npm.json don't match files in inFetchedFilesFS and inRegistryJsonFilesFS",
-  );
-
-  const inFilesExtractedActual = [
-    ...Object.values(f.inFetchedFilesFS).map((v) => Object.keys(v)).flat(),
-    ...Object.keys(f.inRegistryJsonFilesFS),
-  ].sort();
-
-  const transformedFilesFromFixture = Object.keys(f.outTransformedFilesFS)
-    .sort();
-
-  if (
-    inFilesExtractedActual.length !==
-      transformedFilesFromFixture.length
-  ) {
-    console.log("inFilesActual:", inFilesActual);
-    console.log("transformedFiles:", transformedFilesFromFixture);
-    console.log(
-      "files in inFetchedFilesFS and inRegistryJsonFilesFS do not match outTransformedFilesFS",
-    );
-  }
-}
-
-function _fixtureFrom(
-  f: FileStructureTransformerFixture,
-): Fixture {
-  const bin = Deno.args[0];
-  if (!bin) {
-    throw new Error("test expects cli args[0]: binary to execute");
-  }
-
-  const vars: Vars = {
-    "in-path": "./npm.json",
-    "cache-path": "./deno-cache",
-  };
-
-  checkFilesFs(f);
-
-  return {
-    inputs: {
-      args: [
-        bin,
-        "--in-path",
-        vars["in-path"],
-        "--cache-path",
-        vars["cache-path"],
-      ],
-      files: [
-        {
-          path: vars["in-path"],
-          isReal: false,
-          content: f.inNpmJsonContent,
-        },
-        ...Object.entries(f.inRegistryJsonFilesFS).map(([path, content]) => ({
-          path,
-          isReal: false,
-          content,
-        })),
-      ],
-    },
-    outputs: {
-      files: {
-        expected: [
-          ...Object.entries(f.outTransformedFilesFS).map(([path, content]) => ({
-            path: `${vars["cache-path"]}/${path}`,
-            isReal: false,
-            content,
-          })),
-        ],
-      },
-      console: {
-        expected: {
-          stderr: f.outStderr || "",
-          stdout: f.outStdout || "",
-        },
-      },
-    },
-  };
-}
-
-const lockfileTransformerTests: Array<Test> = [
-  {
-    name: "normal",
-    ...fixtureFrom(
-      {
-        inNpmJsonContent: `[
-  {
-    "url": "url1",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "npm",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "archive1.tgz"
-  }
-]`,
-        inFetchedFilesFS: {
-          "archive1.tgz": {
-            "src/file1": "file1_content",
-            "file2": "file2_content",
-          },
-        },
-        inRegistryJsonFilesFS: {},
-        outTransformedFilesFS: {
-          "npm/registry.npmjs.org/@scope/package/version1/src/file1":
-            "file1_content",
-          "npm/registry.npmjs.org/@scope/package/version1/file2":
-            "file2_content",
-        },
-      },
-    ),
-  },
-  {
-    name: "registry.json",
-    ...fixtureFrom(
-      {
-        inNpmJsonContent: `[
-  {
-    "url": "url1/archive1.tgz",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "npm",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "archive1.tgz"
-  },
-  {
-    "url": "registry.json",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "npm",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "registry_json1"
-  }
-]`,
-        inFetchedFilesFS: {
-          "archive1.tgz": {
-            "src/file1": "file1_content",
-            "file2": "file2_content",
-          },
-        },
-        inRegistryJsonFilesFS: {
-          "registry_json1": "registry_json1_content",
-        },
-        outTransformedFilesFS: {
-          "npm/registry.npmjs.org/@scope/package/version1/src/file1":
-            "file1_content",
-          "npm/registry.npmjs.org/@scope/package/version1/file2":
-            "file2_content",
-          "npm/registry.npmjs.org/@scope/package/registry.json":
-            "registry_json1_content",
-        },
-      },
-    ),
-  },
-];
-
-runTests(lockfileTransformerTests);
diff --git a/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerVendor.test.ts b/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerVendor.test.ts
deleted file mode 100644
index ec7d64f8fd22..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/src/fileStructureTransformerVendor.test.ts
+++ /dev/null
@@ -1,254 +0,0 @@
-import {
-  argsToCommand,
-  assertEq,
-  dec,
-  globalPathPrefix,
-  runTests,
-  virtualFileToFs,
-} from "./utils.ts";
-import {
-  Fixture,
-  NestedVirtualFS,
-  PreFn,
-  Test,
-  Vars,
-  VirtualFile,
-  VirtualFS,
-} from "./types.d.ts";
-
-type FileStructureTransformerFixture = {
-  inVendorJsonContent: string;
-  inFetchedFilesFS: VirtualFS;
-  outTransformedFilesFS: VirtualFS;
-  outStdout?: string;
-  outStderr?: string;
-};
-
-function checkFilesFs(f: FileStructureTransformerFixture) {
-  function getOutPaths(jsonContent: string): Array<string> {
-    return (JSON.parse(jsonContent) as Array<any>).map((e: any) =>
-      e.outPath as string
-    );
-  }
-  const inFilesExpected = [
-    ...getOutPaths(f.inVendorJsonContent),
-  ].sort();
-
-  const inFilesActual = [
-    ...Object.keys(f.inFetchedFilesFS),
-  ].sort();
-
-  assertEq(
-    inFilesExpected,
-    inFilesActual,
-    "outPaths in npm.json don't match files in inFetchedFilesFS",
-  );
-
-  const inFilesExtractedActual = [
-    ...Object.values(f.inFetchedFilesFS).map((v) => Object.keys(v)).flat(),
-    "manifest.json",
-  ].sort();
-
-  const transformedFilesFromFixture = Object.keys(f.outTransformedFilesFS)
-    .sort();
-
-  if (
-    inFilesExtractedActual.length !==
-      transformedFilesFromFixture.length
-  ) {
-    console.log("inFilesActual:", inFilesActual);
-    console.log("transformedFiles:", transformedFilesFromFixture);
-    console.log(
-      "files in inFetchedFilesFS and inRegistryJsonFilesFS do not match outTransformedFilesFS",
-    );
-  }
-}
-
-function fixtureFrom(
-  f: FileStructureTransformerFixture,
-): Fixture {
-  const bin = Deno.args[0];
-  if (!bin) {
-    throw new Error("test expects cli args[0]: binary to execute");
-  }
-
-  function pathToAbs(path: string) {
-    return `${Deno.cwd()}/${globalPathPrefix}/${path}`;
-  }
-
-  const vars: Vars = {
-    "url-file-map": pathToAbs("./vendor.json"),
-    "cache-path": pathToAbs("./deno-cache"),
-    "vendor-path": pathToAbs("./vendor"),
-  };
-
-  // checkFilesFs(f);
-
-  return {
-    inputs: {
-      args: [
-        bin,
-        "--url-file-map",
-        vars["url-file-map"],
-        "--cache-path",
-        vars["cache-path"],
-        "--vendor-path",
-        vars["vendor-path"],
-      ],
-      files: [
-        {
-          path: vars["url-file-map"],
-          isReal: false,
-          content: f.inVendorJsonContent,
-        },
-        ...Object.entries(f.inFetchedFilesFS).map(([path, content]) => ({
-          path,
-          isReal: false,
-          content,
-        })),
-      ],
-    },
-    outputs: {
-      files: {
-        expected: [
-          ...Object.entries(f.outTransformedFilesFS).map(([path, content]) => ({
-            path: `${vars["vendor-path"]}/${path}`,
-            isReal: false,
-            content,
-          })),
-        ],
-      },
-      console: {
-        expected: {
-          stderr: f.outStderr || "",
-          stdout: f.outStdout || "",
-        },
-      },
-    },
-  };
-}
-
-const lockfileTransformerTests: Array<Test> = [
-  {
-    name: "jsr_2_files_1_package",
-    fixture: fixtureFrom(
-      {
-        inVendorJsonContent: `[
-  {
-    "url": "https://jsr.io/@scope1/package1/version1/src/file1",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version1",
-        "registry": "jsr",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "src/file1"
-  },
-  {
-    "url": "https://jsr.io/@scope1/package1/version1/file2",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope1/package1@version1",
-        "registry": "jsr",
-        "scope": "scope1",
-        "name": "package1",
-        "version": "version1",
-        "suffix": null
-      }
-    },
-    "outPath": "file2"
-  }
-]`,
-        inFetchedFilesFS: {
-          "src/file1": "file1_content",
-          "file2": "file2_content",
-        },
-        outTransformedFilesFS: {
-          "manifest.json": `{
-  "modules": {
-    "https://jsr.io/@scope1/package1/version1/file2": {},
-    "https://jsr.io/@scope1/package1/version1/src/file1": {}
-  }
-}`,
-          "jsr.io/@scope1/package1/version1/src/#file1_c147e.js":
-            "file1_content",
-          "jsr.io/@scope1/package1/version1/#file2_33778.js": "file2_content",
-        },
-      },
-    ),
-  },
-  {
-    name: "jsr_2_files_2_packages",
-    fixture: fixtureFrom(
-      {
-        inVendorJsonContent: `[
-  {
-    "url": "https://jsr.io/@scope1/package1/version1/file1",
-    "outPath": "file1"
-  },
-  {
-    "url": "https://jsr.io/@scope2/package2/version1/file2",
-    "outPath": "file2"
-  }
-]`,
-        inFetchedFilesFS: {
-          "file1": "file1_content",
-          "file2": "file2_content",
-        },
-        outTransformedFilesFS: {
-          "manifest.json": `{
-  "modules": {
-    "https://jsr.io/@scope1/package1/version1/file1": {},
-    "https://jsr.io/@scope2/package2/version1/file2": {}
-  }
-}`,
-          "jsr.io/@scope1/package1/version1/#file1_c147e.js": "file1_content",
-          "jsr.io/@scope2/package2/version1/#file2_33778.js": "file2_content",
-        },
-      },
-    ),
-  },
-  {
-    name: "jsr_and_https",
-    fixture: fixtureFrom(
-      {
-        inVendorJsonContent: `[
-  {
-    "url": "https://esm.sh/@scope1/package1/version1/file1",
-    "outPath": "file1"
-  },
-  {
-    "url": "https://jsr.io/@scope2/package2/version1/file2",
-    "outPath": "file2"
-  }
-]`,
-        inFetchedFilesFS: {
-          "file1": "file1_content",
-          "file2": "file2_content",
-        },
-        outTransformedFilesFS: {
-          "manifest.json": `{
-  "modules": {
-    "https://esm.sh/@scope1/package1/version1/file1": {},
-    "https://jsr.io/@scope2/package2/version1/file2": {}
-  }
-}`,
-          "esm.sh/@scope1/package1/version1/#file1_c147e.js": "file1_content",
-          "jsr.io/@scope2/package2/version1/#file2_33778.js": "file2_content",
-        },
-      },
-    ),
-  },
-];
-
-runTests(lockfileTransformerTests);
diff --git a/pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts b/pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts
deleted file mode 100644
index d36511dc7078..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts
+++ /dev/null
@@ -1,366 +0,0 @@
-import { runTests } from "./utils.ts";
-import { Fixture, Test, Vars } from "./types.d.ts";
-
-type LockfileTransformerFixture = {
-  inLockJsonContent: string;
-  outJsrJsonContent: string;
-  outNpmJsonContent: string;
-  outHttpsJsonContent: string;
-  outStdout?: string;
-  outStderr?: string;
-};
-
-function fixtureFrom(f: LockfileTransformerFixture): Fixture {
-  const bin = Deno.args[0]
-  if (!bin) {
-    throw new Error("test expects cli args[0]: binary to execute")
-  }
-
-  const vars: Vars = {
-    "in-path": "./first-deno.lock",
-    "out-path-jsr": "./jsr.json",
-    "out-path-npm": "./npm.json",
-    "out-path-https": "./https.json",
-  };
-
-  return {
-    inputs: {
-      args: [
-        bin,
-        "--in-path",
-        vars["in-path"],
-        "--out-path-jsr",
-        vars["out-path-jsr"],
-        "--out-path-npm",
-        vars["out-path-npm"],
-        "--out-path-https",
-        vars["out-path-https"],
-      ],
-      files: [{
-        path: vars["in-path"],
-        isReal: false,
-        content: f.inLockJsonContent,
-      }],
-    },
-    outputs: {
-      files: {
-        expected: [
-          {
-            path: vars["out-path-npm"],
-            isReal: false,
-            content: JSON.stringify(JSON.parse(f.outNpmJsonContent), null, 2),
-          },
-          {
-            path: vars["out-path-https"],
-            isReal: false,
-            content: JSON.stringify(JSON.parse(f.outHttpsJsonContent), null, 2),
-          },
-          {
-            path: vars["out-path-jsr"],
-            isReal: false,
-            content: JSON.stringify(JSON.parse(f.outJsrJsonContent), null, 2),
-          },
-        ],
-      },
-      console: {
-        expected: {
-          stderr: f.outStderr || "",
-          stdout: f.outStdout || "",
-        },
-      },
-    },
-  };
-}
-
-const lockfileTransformerTests: Array<Test> = [
-  {
-    name: "empty-lock",
-    fixture: fixtureFrom({
-      inLockJsonContent: `
-{
-  "version": "5"
-}`,
-      outJsrJsonContent: `[]`,
-      outNpmJsonContent: `[]`,
-      outHttpsJsonContent: `[]`,
-    }),
-  },
-  {
-    name: "unused-keys",
-    fixture: fixtureFrom({
-      inLockJsonContent: `
-{
-  "version": "5",
-  "other-keys-are-unused": "doesn't matter",
-  "also-unused": "doesn't matter"
-}`,
-      outJsrJsonContent: `[]`,
-      outNpmJsonContent: `[]`,
-      outHttpsJsonContent: `[]`,
-    }),
-  },
-  {
-    name: "check-lock-version",
-    fixture: fixtureFrom({
-      inLockJsonContent: `
-{
-  "version": "unknown"
-}`,
-      outJsrJsonContent: `[]`,
-      outNpmJsonContent: `[]`,
-      outHttpsJsonContent: `[]`,
-      outStderr: `
-      WARNING: using deno.lock with a version unknown by nixpkgs buildDenoPackage: "unknown"
-
-      The build might fail because of this.
-
-      Consider creating an issue in nixpkgs, if it there is not already one for that version.
-
-`,
-    }),
-  },
-  {
-    name: "just-jsr",
-    fixture: fixtureFrom({
-      inLockJsonContent: `
-{
-  "version": "5",
-  "jsr": {
-    "@scope/package@version1": {
-      "integrity": "hash1"
-    }
-  }
-}`,
-      outJsrJsonContent: `
-[
-  {
-    "url": "https://jsr.io/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      outNpmJsonContent: `[]`,
-      outHttpsJsonContent: `[]`,
-    }),
-  },
-
-  {
-    name: "just-https",
-    fixture: fixtureFrom({
-      inLockJsonContent: `
-{
-  "version": "5",
-  "remote": {
-    "https://url1.com/path": "hash1",
-    "https://esm.sh/package@version?target=esnext": "hash2",
-    "https://esm.sh/package@version": "hash3"
-  }
-}`,
-      outJsrJsonContent: `[]`,
-      outNpmJsonContent: `[]`,
-      outHttpsJsonContent: `
-[
-  {
-    "url": "https://url1.com/path",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "url1.com"
-    }
-  },
-  {
-    "url": "https://esm.sh/package@version?target=esnext",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "esm.sh",
-      "original_url": "https://esm.sh/package@version?target=esnext"
-    }
-  },
-  {
-    "url": "https://esm.sh/package@version?target=denonext",
-    "hash": "hash3",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "esm.sh",
-      "original_url": "https://esm.sh/package@version"
-    }
-  }
-]`,
-    }),
-  },
-  {
-    name: "just-npm",
-    fixture: fixtureFrom({
-      inLockJsonContent: `{
-  "version": "5",
-  "npm": {
-    "@scope/package@version1": {
-      "integrity": "hash1"
-    },
-    "package@version2": {
-      "integrity": "hash2"
-    }
-  }
-}`,
-      outJsrJsonContent: `[]`,
-      outNpmJsonContent: `
-[
-  {
-    "url": "https://registry.npmjs.org/@scope/package/-/package-version1.tgz",
-    "hash": "hash1",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "npm",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  },
-  {
-    "url": "https://registry.npmjs.org/package/-/package-version2.tgz",
-    "hash": "hash2",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "package@version2",
-        "registry": "npm",
-        "scope": null,
-        "name": "package",
-        "version": "version2",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      outHttpsJsonContent: ` []`,
-    }),
-  },
-  {
-    name: "jsr+npm+https",
-    fixture: fixtureFrom({
-      inLockJsonContent: `{
-  "version": "5",
-  "jsr": {
-    "@scope/package@version1": {
-      "integrity": "hash1"
-    }
-  },
-  "npm": {
-    "@scope/package@version1": {
-      "integrity": "hash1"
-    },
-    "package@version2": {
-      "integrity": "hash2"
-    }
-  },
-  "remote": {
-    "https://url1.com/path": "hash1",
-    "https://esm.sh/package@version?target=esnext": "hash2",
-    "https://esm.sh/package@version": "hash3"
-  }
-}`,
-      outJsrJsonContent: `[
-  {
-    "url": "https://jsr.io/@scope/package/version1_meta.json",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "jsr",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "jsr",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      outNpmJsonContent: `[
-  {
-    "url": "https://registry.npmjs.org/@scope/package/-/package-version1.tgz",
-    "hash": "hash1",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "@scope/package@version1",
-        "registry": "npm",
-        "scope": "scope",
-        "name": "package",
-        "version": "version1",
-        "suffix": null
-      }
-    }
-  },
-  {
-    "url": "https://registry.npmjs.org/package/-/package-version2.tgz",
-    "hash": "hash2",
-    "hashAlgo": "sha512",
-    "meta": {
-      "registry": "npm",
-      "packageSpecifier": {
-        "fullString": "package@version2",
-        "registry": "npm",
-        "scope": null,
-        "name": "package",
-        "version": "version2",
-        "suffix": null
-      }
-    }
-  }
-]`,
-      outHttpsJsonContent: `
-[
-  {
-    "url": "https://url1.com/path",
-    "hash": "hash1",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "url1.com"
-    }
-  },
-  {
-    "url": "https://esm.sh/package@version?target=esnext",
-    "hash": "hash2",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "esm.sh",
-      "original_url": "https://esm.sh/package@version?target=esnext"
-    }
-  },
-  {
-    "url": "https://esm.sh/package@version?target=denonext",
-    "hash": "hash3",
-    "hashAlgo": "sha256",
-    "meta": {
-      "registry": "esm.sh",
-      "original_url": "https://esm.sh/package@version"
-    }
-  }
-]
-`,
-    }),
-  },
-];
-
-runTests(lockfileTransformerTests);
diff --git a/pkgs/test/build-deno-package/integration-tests/src/types.d.ts b/pkgs/test/build-deno-package/integration-tests/src/types.d.ts
deleted file mode 100644
index 16eee4165be5..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/src/types.d.ts
+++ /dev/null
@@ -1,36 +0,0 @@
-export type Args = Array<string>;
-export type Vars = Record<string, string>;
-export type VirtualFile = {
-  path: string;
-  content: string;
-  isReal: boolean;
-};
-export type Console = {
-  stderr?: string;
-  stdout?: string;
-  code?: number;
-};
-export type Fixture = {
-  inputs: {
-    args: Args;
-    files: Array<VirtualFile>;
-  };
-  outputs: {
-    files: {
-      actual?: Array<VirtualFile>;
-      expected: Array<VirtualFile>;
-    };
-    console: {
-      actual?: Console;
-      expected: Console;
-    };
-  };
-};
-export type PreFn = () => Promise<(() => Promise<void>) | void>;
-export type Test = {
-  name: string;
-  fixture: Fixture;
-  preFn?: PreFn;
-};
-export type VirtualFS = Record<string, string>;
-export type NestedVirtualFS = Record<string, VirtualFS>;
diff --git a/pkgs/test/build-deno-package/integration-tests/src/utils.ts b/pkgs/test/build-deno-package/integration-tests/src/utils.ts
deleted file mode 100644
index c329c537b751..000000000000
--- a/pkgs/test/build-deno-package/integration-tests/src/utils.ts
+++ /dev/null
@@ -1,211 +0,0 @@
-import { Args, Fixture, Test, VirtualFile } from "./types.d.ts";
-
-export const globalPathPrefix = "./testFolder";
-
-export const enc = new TextEncoder();
-export const dec = new TextDecoder();
-
-export async function virtualFileToFs(f: VirtualFile) {
-  if (f.isReal) {
-    return;
-  }
-  const splits = f.path.split("/");
-  if (splits.length > 1) {
-    const basePath = splits.slice(0, -1).join("/");
-    await Deno.mkdir(basePath, { recursive: true });
-  }
-  await Deno.writeFile(
-    f.path,
-    enc.encode(f.content),
-  );
-}
-
-async function fsToVirtualFile(path: string): Promise<VirtualFile> {
-  return {
-    path,
-    content: dec.decode(
-      await Deno.readFile(path),
-    ),
-    isReal: true,
-  };
-}
-
-export function argsToCommand(args: Args, restOptions?: any): Deno.Command {
-  return new Deno.Command(args[0], {
-    args: args.slice(1),
-    ...restOptions,
-  });
-}
-
-async function argsToPipe(
-  ...argss: Args[]
-): Promise<{ statuses: Deno.CommandStatus[]; output: Deno.CommandOutput }> {
-  if (argss.length < 2) {
-    throw "to few commands";
-  }
-
-  const cmds = argss.map((args) =>
-    argsToCommand(args, {
-      stdin: "piped",
-      stdout: "piped",
-    })
-  );
-
-  const processes = cmds.map((cmd) => cmd.spawn());
-  processes.forEach((p, i, arr) => {
-    if (i >= (arr.length - 1)) {
-      return;
-    }
-    p.stdout.pipeTo(arr[i + 1].stdin);
-  });
-
-  processes[0].stdin?.close();
-
-  return {
-    statuses: await Promise.all(processes.map(async (p) => {
-      return await p.status;
-    })),
-    output: await processes.at(-1)!.output(),
-  };
-}
-
-function deepEquals(a: any, b: any, visited = new WeakMap()): boolean {
-  // Handle identical values (including NaN)
-  if (Object.is(a, b)) return true;
-
-  // Handle null or primitive types
-  if (
-    typeof a !== "object" || a === null || typeof b !== "object" || b === null
-  ) {
-    return false;
-  }
-
-  // Prevent infinite recursion on circular refs
-  if (visited.has(a)) {
-    return visited.get(a) === b;
-  }
-  visited.set(a, b);
-
-  // Handle Arrays
-  if (Array.isArray(a)) {
-    if (!Array.isArray(b) || a.length !== b.length) return false;
-    return a.every((val, i) => deepEquals(val, b[i], visited));
-  }
-
-  // Handle general objects
-  const keysA = Object.keys(a);
-  const keysB = Object.keys(b);
-  if (keysA.length !== keysB.length) return false;
-  for (const key of keysA) {
-    if (!Object.prototype.hasOwnProperty.call(b, key)) return false;
-    if (!deepEquals(a[key], b[key], visited)) return false;
-  }
-
-  return true;
-}
-
-async function fancyDiff(actual: VirtualFile, expected: VirtualFile) {
-  if (actual.path === expected.path) {
-    expected.path += ".expected";
-  }
-  await virtualFileToFs(actual);
-  await virtualFileToFs(expected);
-  const { output: { stdout }, statuses } = await argsToPipe([
-    "diff",
-    "-u",
-    actual.path,
-    expected.path,
-  ], ["diff-so-fancy"]);
-  if (statuses.some((v) => v.code > 0)) {
-    console.log(dec.decode(stdout));
-    assertEq(statuses[0].code, 0, "diff exited with non-zero");
-  }
-}
-
-export function assertEq(a: any, b: any, msg?: string) {
-  if (!deepEquals(a, b)) {
-    const aString = typeof a === "object" ? JSON.stringify(a, null, 2) : a;
-    const bString = typeof b === "object" ? JSON.stringify(b, null, 2) : b;
-    const _msg = `Assertion failed:
-"${aString}"
-  ===
-"${bString}"
-`;
-    throw new Error(_msg + (msg || ""));
-  }
-}
-
-async function runTest(
-  f: Fixture,
-  preFn?: () => Promise<(() => Promise<void>) | void>,
-) {
-  try {
-    await Deno.remove("testFolder", { recursive: true });
-  } catch (e) {
-  }
-  await Deno.mkdir("testFolder", { recursive: true });
-  Deno.chdir("testFolder");
-  let cleanupFn: (() => Promise<void>) | void = async () => {};
-  if (preFn !== undefined) {
-    cleanupFn = await preFn();
-  }
-
-  try {
-    await Promise.all(f.inputs.files.map(virtualFileToFs));
-
-    const command = argsToCommand(f.inputs.args);
-    const { code, stdout, stderr } = await command.output();
-    f.outputs.console.actual = {
-      stderr: dec.decode(stderr),
-      stdout: dec.decode(stdout),
-      code: Number(code),
-    };
-
-    console.log(f.outputs.console.actual!.stderr);
-    console.log(f.outputs.console.actual!.stdout);
-
-    if (f.outputs.console.expected.stderr !== undefined) {
-      assertEq(
-        f.outputs.console.actual.stderr,
-        f.outputs.console.expected.stderr,
-      );
-    }
-    if (f.outputs.console.expected.stdout !== undefined) {
-      assertEq(
-        f.outputs.console.actual.stdout,
-        f.outputs.console.expected.stdout,
-      );
-    }
-    if (f.outputs.console.expected.code !== undefined) {
-      assertEq(
-        f.outputs.console.actual.code,
-        f.outputs.console.expected.code,
-      );
-    }
-
-    f.outputs.files.actual = await Promise.all(
-      f.outputs.files.expected.map(async (f) => await fsToVirtualFile(f.path)),
-    );
-
-    await Promise.all(f.outputs.files.expected.map(async (expected, i) => {
-      const actual = f.outputs.files.actual![i];
-      await fancyDiff(actual, expected);
-    }));
-  } finally {
-    if (cleanupFn) {
-      await cleanupFn();
-    }
-    Deno.chdir("..");
-  }
-}
-
-export function runTests(
-  tests: Test[],
-) {
-  tests.forEach((test) => {
-    Deno.test({
-      name: test.name,
-      fn: async () => await runTest(test.fixture, test.preFn),
-    });
-  });
-}
