From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: 3.6.2 -. 3.8.1
Date: Tue, 14 Apr 2026 20:00:26 +0000
Message-ID: <490347.c4246752957@nixpkgs.nixlore.dev>
In-Reply-To: <490347@nixpkgs.nixlore.dev>
References: <490347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490347#issuecomment-4246752957
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a few moments today to investigate build errors, seems to be fault of [`scripts/build/build-oxc-wasm-parser.js`](https://github.com/prettier/prettier/blob/3.8.1/scripts/build/build-oxc-wasm-parser.js#L28) eventually executing something resembling `yarn add '@oxc-parser/binding-wasm32-wasi@0.99.0'` within sandbox

And sandbox has not any network access

But, spelunking through the `buildOxcWasmParser` function, and its file-level variables hints that it may be possible to inject this dependency into project's root-level `.tmp/` directory

Here be the bits of code from `scripts/build/build-oxc-wasm-parser.js` that lead me to this belief;
```javascript
import packageJson from "../../package.json" with { type: "json" };

const DIRECTORY_NAME = "prettier-oxc-wasm-parser";

const TEMPORARY_DIRECTORY = new URL("../../.tmp/", import.meta.url);

/* ... */
function buildOxcWasmParser() {
  const version = packageJson.dependencies["oxc-parser"];
  const directory = new URL(
    `./${DIRECTORY_NAME}@${version}/`,
    TEMPORARY_DIRECTORY,
  );
  /*...*/
}
```
## Edit 2026-04-18 16:45

Explored packaging the `oxc-parser` today and ooof, this is likely to cause future friction!

- [`oxc-project/oxc`](https://github.com/oxc-project/oxc) is a Rust project that compiles to WASM and publishes stuff to NPM with slightly different version(s) than what's tagged on GitHub, so `builtins.fetchTarball`-ing from NPM seems the least painful option
- [`oxc-parser`](https://www.npmjs.com/package/oxc-parser) uses `pnpm` for builds, but doesn't supply a lock-file when packaging to NPM, so I've ~~attached one~~ attempted to attach one to this here post that _should_ satisfy Nix hooks, however that results in GitHub having issues of "We don't support that file type. Try again with ... YAML...", so yeah, that's cool x-]
- `pnpm build` (eventually) uses `napi` however the NixOS's `pkgs.napi-rs-cli` does not recognize `--esm`;
   ```json
   {
     "...": "...",
     "scripts": {
       "build-dev": "napi build --esm --platform --js bindings.js --dts index.d.ts --output-dir src-js",
       "build": "pnpm run build-dev --features allocator --release",
     },
     "...": "..."
   }
   ```
- patching the `package.json` file's script to point to `node_modules` path for `napi` results in "that's a directory" sorts of errors :-|

Partially functional patch for packaging `prettier-oxc-wasm-parser`
```diff
diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 983ebbece122..d44f588ffc6e 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -1,15 +1,17 @@
+let
+  pkgs = (import <nixpkgs> { }).pkgs;
+in
 {
-  fetchFromGitHub,
-  lib,
-  makeBinaryWrapper,
-  nodejs,
-  stdenv,
-  versionCheckHook,
-  yarn-berry,
+  fetchFromGitHub ? pkgs.fetchFromGitHub,
+  lib ? pkgs.lib,
+  makeBinaryWrapper ? pkgs.makeBinaryWrapper,
+  nodejs ? pkgs.nodejs,
+  stdenv ? pkgs.stdenv,
+  versionCheckHook ? pkgs.versionCheckHook,
+  yarn-berry ? pkgs.yarn-berry,
   plugins ? [ ],
 }:
 let
-  ## Blame NodeJS
   exportRelativePathOf =
     let
       nodeExportAttrAddresses = [
@@ -68,7 +70,90 @@ let
         pathAbsoluteNaive -> ${pathAbsoluteNaive}
         pathAbsoluteFallback -> ${pathAbsoluteFallback}
       '' throw "${plugin.pname}: does not provide parse-able entry point";
+
   yarnHash = "sha256-WncAReGKs9cZvPTf87bKKOrmte5ORyHOb5pTAgHsb8M=";
+
+  prettier-oxc-wasm-parser =
+    let
+      fetchPnpmDeps = pkgs.fetchPnpmDeps;
+      pnpmConfigHook = pkgs.pnpmConfigHook;
+      pnpm_9 = pkgs.pnpm_9;
+      napi-rs-cli = pkgs.napi-rs-cli;
+    in
+    stdenv.mkDerivation (finalAttrs: {
+      pname = "oxc-parser";
+      version = "0.99.0";
+
+      src = builtins.fetchTarball {
+        url = "https://registry.npmjs.org/oxc-parser/-/${finalAttrs.pname}-${finalAttrs.version}.tgz";
+        sha256 = "18j0hqawkmbndss7fdksms7a80n856f137z8cdj4lr7hn0wmzcfn";
+      };
+
+      nativeBuildInputs = [
+        # napi-rs-cli
+        nodejs
+        pnpmConfigHook
+        pnpm_9
+      ];
+
+      prePnpmInstall = ''
+        install --mode=644 -T ${./pnpm-lock_prettier-oxc-wasm-parser.yaml} ./pnpm-lock.yaml
+      '';
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (finalAttrs)
+          pname
+          version
+          src
+          prePnpmInstall
+          ;
+
+        pnpm = pnpm_9;
+        fetcherVersion = 2;
+        hash = "sha256-WR2NJ18jB7N2U4DQjqqiZvSiR8dpY21oUh4yd54vhBQ=";
+
+        ## TODO: add following pnpm command to some update script maybe
+        # patchPhase = ''
+        #   pnpm install --no-frozen-lockfile --ignore-scripts
+        #   cat ./pnpm-lock.yaml
+        #   exit 1
+        # '';
+      };
+
+      patchPhase = ''
+        sed -i --regexp-extended --expression '/^\s+"build-dev":.*/ {
+          s#napi#./node_modules/@napi-rs/wasm-runtime#;
+        }' package.json
+      '';
+
+      buildPhase = ''
+        runHook preBuild
+
+        ls -hal ./node_modules/@napi-rs/wasm-runtime
+        ls -hal ../.pnpm/@napi-rs+wasm-runtime@1.0.7/node_modules/@napi-rs/wasm-runtime
+        pnpm build
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir $out
+        cp -r ./node_modules ./dist ./package.json $out/
+
+        runHook postInstall
+      '';
+
+      doCheck = false;
+      doInstallCheck = false;
+
+      meta = {
+        description = "A collection of high-performance JavaScript tools";
+        homepage = "https://github.com/oxc-project/oxc";
+        license = "MIT";
+      };
+    });
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
@@ -94,6 +179,11 @@ stdenv.mkDerivation (finalAttrs: {
     yarn-berry.yarnBerryConfigHook
   ];
 
+  postPatch = ''
+    mkdir -vp ./.tmp/prettier-oxc-wasm-parser
+    cp -r ${prettier-oxc-wasm-parser.out} ./.tmp/prettier-oxc-wasm-parser/
+  '';
+
   installPhase = ''
     runHook preInstall
 
```
