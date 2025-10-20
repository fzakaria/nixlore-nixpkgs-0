From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/45] fetchDenoDeps: add end user docs for fetchDenoDeps
Date: Mon, 20 Oct 2025 16:53:03 +0000
Message-ID: <453904.patch.c30a80aa9abf@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/c30a80aa9abfb47b16c82c0c38f4b9be571f4020
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../javascript.section.md                     | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index d19884154438..929b281bcb7f 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -909,6 +909,84 @@ stdenv.mkDerivation (finalAttrs: {
 })
 ```
 
+### fetchDenoDeps {#javascript-fetchDenoDeps}
+
+`fetchDenoDeps` allows you to create a derivation containing all dependencies needed to run a [Deno](https://deno.com/) package.
+
+### Usage
+
+1. Define the derivation for the dependencies like this:
+
+    ```nix
+    { fetchDenoDeps }:
+    {
+      my-deps = fetchDenoDeps {
+        name = "<name>";
+        denoLock = ./path/to/lockfile;
+        hash = "<hash>";
+      };
+    }
+    ```
+
+
+2. Use the deps build like this:
+
+    ```nix
+    { stdenvNoCC, my-deps }:
+    {
+      my-deno-package = stdenvNoCC.mkDerivation {
+        name = "<name>";
+        src = ./path/to/project/src;
+        buildPhase = ''
+          # copy the deps to the required location
+          cp -r --no-preserve=mode ${my-deps.denoDeps}/* ./
+
+          # Now you can run the project using deps
+          # you need to activate [deno's vendor feature](https://docs.deno.com/runtime/fundamentals/modules/#vendoring-remote-modules)
+          # you need to use the `$DENO_DIR` env var, to point deno to the correct local cache
+          DENO_DIR=./.deno deno run --cached-only --frozen --vendor ./main.ts
+        '';
+        installPhase = ''
+          cp -r ./path/to/build/result $out
+        '';
+      };
+    }
+    ```
+
+    Or like this:
+
+    ```sh
+    nix-build ./default.nix -A my-deps.denoDeps
+    cp -r --no-preserve=mode ./result/* ./
+    DENO_DIR=./.deno deno run --cached-only --frozen --vendor ./main.ts
+    ```
+
+#### Missing deno features {#javascript-fetchDenoDeps-missing-deno-features}
+
+There are a number of features that are supported by the Deno CLI, but not by this build helper, yet.
+If a package uses one of those features, this build helper can't be used.
+
+- [`nodeModulesDir`](https://docs.deno.com/runtime/fundamentals/node/#node_modules) &
+[`--allow-scripts`](https://docs.deno.com/runtime/reference/CLI/add/#options-allow-scripts)
+- [private HTTPS repositories](https://docs.deno.com/runtime/fundamentals/modules/#private-repositories)
+- [`.npmrc`](https://docs.npmjs.com/CLI/v8/configuring-npm/npmrc)
+
+##### Type files {#javascript-fetchDenoDeps-missing-deno-features-type-files}
+
+Additionally fetched type files are not fetched and don't end up in the derivation.
+
+This includes files imported with:
+
+- [@ts-types/@deno-types](https://docs.deno.com/runtime/reference/ts_config_migration/#providing-types-when-importing)
+- [triple slash directive](https://docs.deno.com/runtime/reference/ts_config_migration/#triple-slash-directive)
+- [deno.json's compilerOption.types](https://docs.deno.com/runtime/reference/ts_config_migration/#supplying-%22types%22-in-deno.json)
+- [`X-Typescript-Types: <url>` response header](https://docs.deno.com/runtime/fundamentals/typescript/#providing-types-for-http-modules).
+
+You can still run `deno run` to run the project.
+
+But you will get an error when running `deno check` or `deno compile`.
+In that case, you need to add the `--no-check` flag.
+
 ## Outside Nixpkgs {#javascript-outside-nixpkgs}
 
 There are some other tools available, which are written in the Nix language.
