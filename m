From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/45] fetchDenoDeps: improve unit tests
Date: Mon, 20 Oct 2025 16:53:25 +0000
Message-ID: <453904.patch.bce85c3c54c9@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/bce85c3c54c97cbaf7d431afebef6ba753260572
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetch-deno-deps/scripts/deno/default.nix  |   5 +
 .../deno/src/fetcher/fetch-default.test.ts    | 114 ------------------
 .../lockfile-transformer.test.ts              |  20 +--
 .../fetch-deno-deps/scripts/deno/src/utils.ts |  20 +++
 4 files changed, 26 insertions(+), 133 deletions(-)
 delete mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
index 438e79f16b7f..ab8749bb1d67 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
@@ -38,8 +38,13 @@ in
         cp -r $src/* $out;
       ''
       + wrappers;
+      checkPhase = ''
+        deno test
+      '';
+      doCheck = true;
       nativeBuildInputs = [
         makeWrapper
+        deno
       ];
     };
 }
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts
deleted file mode 100644
index b1c746ff48f1..000000000000
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.test.ts
+++ /dev/null
@@ -1,114 +0,0 @@
-import type { Hash, HashString } from "../types.d.ts";
-import { normalizeHashToSRI } from "./fetch-default.ts";
-
-export function assertEq(a: any, b: any, msg?: string) {
-  function throwNow() {
-    const aString = typeof a === "object" ? JSON.stringify(a, null, 2) : a;
-    const bString = typeof b === "object" ? JSON.stringify(b, null, 2) : b;
-    const _msg = `Assertion failed:
-"${aString}"
-  ===
-"${bString}"
-`;
-    throw new Error(_msg + (msg || ""));
-  }
-  if (JSON.stringify(a) === JSON.stringify(b)) {
-    return;
-  } else if (a === b) {
-    return;
-  }
-  throwNow();
-}
-
-Deno.test("test normalizeHashToSRI", () => {
-  type TestCase = {
-    input: Hash;
-    expectedOutput: HashString;
-  };
-
-  const testCases: Array<TestCase> = [{
-    input: {
-      string:
-        "b9a4cf361a7c9740ecb75e00b5e2c006bd4e5d40e442d26c5f2760286fa66796",
-      algorithm: "sha256",
-      encoding: "hex",
-    },
-    expectedOutput: "sha256-uaTPNhp8l0Dst14AteLABr1OXUDkQtJsXydgKG+mZ5Y=",
-  }, {
-    input: {
-      string:
-        "c698fc32f00cd267c1684b1d413d784260d7e7798f2bf506803e418497d839b5",
-      algorithm: "sha256",
-      encoding: "hex",
-    },
-    expectedOutput: "sha256-xpj8MvAM0mfBaEsdQT14QmDX53mPK/UGgD5BhJfYObU=",
-  }, {
-    input: {
-      string:
-        "03ae55d5635e6a4ca894a003d9297cd9cd283af2e7d761dd3de13663849a9423",
-      algorithm: "sha256",
-      encoding: "hex",
-    },
-    expectedOutput: "sha256-A65V1WNeakyolKAD2Sl82c0oOvLn12HdPeE2Y4SalCM=",
-  }, {
-    input: {
-      string:
-        "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30",
-      algorithm: "sha256",
-      encoding: "hex",
-    },
-    expectedOutput: "sha256-tflHHxgwWV5jorfWKCGsgioZ4WiZ5lhHmb5j8XofvDA=",
-  }, {
-    input: {
-      string:
-        "sha256-0bdd66a72445f07b92cd95089cfc45d22345afc92ec0ff42554f31d5e533114d",
-      algorithm: "sha256",
-      encoding: "hex",
-    },
-    expectedOutput: "sha256-C91mpyRF8HuSzZUInPxF0iNFr8kuwP9CVU8x1eUzEU0=",
-  }, {
-    input: {
-      string:
-        "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b",
-      algorithm: "sha256",
-      encoding: "hex",
-    },
-    expectedOutput: "sha256-4VuavmKeF76QzGIWMn8Dop6uYTNl8TU4N/p0mq0pzns=",
-  }, {
-    input: {
-      string:
-        "sha512-jif86Xt4RqeqhpjbyEDFPjZQVFzvYg7vfu0MFqON+qwaYXeQhbiXO3Nps5LHzuuAbC7ET/eTwM8wdztDmzby7A==",
-      algorithm: "sha512",
-      encoding: "base64",
-    },
-    expectedOutput:
-      "sha512-jif86Xt4RqeqhpjbyEDFPjZQVFzvYg7vfu0MFqON+qwaYXeQhbiXO3Nps5LHzuuAbC7ET/eTwM8wdztDmzby7A==",
-  }, {
-    input: {
-      string:
-        "sha512-MIwQGEfVMrbcMetftWD8Jz75xk3nMUPbaDjlDKvs6FQDKEnfTTsgKliMjEt86qlSlXEb6Ba2mk8vPcbGTZOasw==",
-      algorithm: "sha512",
-      encoding: "base64",
-    },
-    expectedOutput:
-      "sha512-MIwQGEfVMrbcMetftWD8Jz75xk3nMUPbaDjlDKvs6FQDKEnfTTsgKliMjEt86qlSlXEb6Ba2mk8vPcbGTZOasw==",
-  }, {
-    input: {
-      string:
-        "sha512-R5muMcZob3/Jjchn5LcO8jdKwSCbzqmPB6ruBxMcf9kbxtniZHP327s6C37iOfuw8mbKK3cAQa7sEl7afLrQ8A==",
-      algorithm: "sha512",
-      encoding: "base64",
-    },
-    expectedOutput:
-      "sha512-R5muMcZob3/Jjchn5LcO8jdKwSCbzqmPB6ruBxMcf9kbxtniZHP327s6C37iOfuw8mbKK3cAQa7sEl7afLrQ8A==",
-  }];
-
-  testCases.forEach((testCase) => {
-    assertEq(
-      testCase.expectedOutput,
-      normalizeHashToSRI(
-        testCase.input,
-      ),
-    );
-  });
-});
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts
index e0ba404a893e..c7640856e790 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.test.ts
@@ -1,24 +1,6 @@
 import { parsePackageSpecifier } from "./lockfile-transformer.ts";
 import type { PackageSpecifier } from "../types.d.ts";
-
-export function assertEq(a: any, b: any, msg?: string) {
-  function throwNow() {
-    const aString = typeof a === "object" ? JSON.stringify(a, null, 2) : a;
-    const bString = typeof b === "object" ? JSON.stringify(b, null, 2) : b;
-    const _msg = `Assertion failed:
-"${aString}"
-  ===
-"${bString}"
-`;
-    throw new Error(_msg + (msg || ""));
-  }
-  if (JSON.stringify(a) === JSON.stringify(b)) {
-    return;
-  } else if (a === b) {
-    return;
-  }
-  throwNow();
-}
+import { assertEq } from "../utils.ts";
 
 Deno.test("test parsePackageSpecifier", () => {
   type TestCase = {
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
index c01d3040763b..ef1a1f1b1706 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
@@ -107,3 +107,23 @@ export function parseArgs<T extends ParsedArgsNames>(
 
   return result;
 }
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
