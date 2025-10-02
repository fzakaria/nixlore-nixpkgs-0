From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] typescript: prefer GitHub source instead of npmjs
Date: Thu, 02 Oct 2025 11:57:02 +0000
Message-ID: <447976.patch.92506dd8e437@nixpkgs.nixlore.dev>
In-Reply-To: <447976@nixpkgs.nixlore.dev>
References: <447976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447976/commits/92506dd8e437639b8ebf008ac1b8c87e45a2221b
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repository had incorrect revisions for tags up to 5.8.3.
This issue was fixed in https://github.com/microsoft/TypeScript/commit/837e3a1df996b505e1d376fa46166740b7ed5450,
and the tags were subsequently recreated.

We can now revert the following commits:

- 38b1b87e90340d1a10f3b96cc602ddf9ba950c4c
- 054a2da8f20fb7396d5f08adab1f6ee29a7a7eea
- 1ef2f0078ca0fd4f61e6851a511cde3f7ad32964 # Except the updating version
---
 .../disable-dprint-dstBundler.patch           | 15 +++++
 pkgs/by-name/ty/typescript/package-lock.json  | 20 ------
 pkgs/by-name/ty/typescript/package.nix        | 64 +++++--------------
 pkgs/by-name/ty/typescript/update.bash        | 23 -------
 4 files changed, 30 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch
 delete mode 100644 pkgs/by-name/ty/typescript/package-lock.json
 delete mode 100644 pkgs/by-name/ty/typescript/update.bash

diff --git a/pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch b/pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch
new file mode 100644
index 000000000000..95ccf411a93e
--- /dev/null
+++ b/pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch
@@ -0,0 +1,15 @@
+Disable dprint on dstBundler
+
+dprint fails on sandbox, because it requires internet access to install its
+plugins.
+
+--- a/scripts/dtsBundler.mjs
++++ b/scripts/dtsBundler.mjs
+@@ -430,5 +430,5 @@
+     return result.replace(/\r\n/g, "\n");
+ }
+ 
+-fs.writeFileSync(output, dprint(publicContents));
+-fs.writeFileSync(internalOutput, dprint(internalContents));
++fs.writeFileSync(output, publicContents);
++fs.writeFileSync(internalOutput, internalContents);
diff --git a/pkgs/by-name/ty/typescript/package-lock.json b/pkgs/by-name/ty/typescript/package-lock.json
deleted file mode 100644
index 37ce5b206452..000000000000
--- a/pkgs/by-name/ty/typescript/package-lock.json
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  "name": "typescript",
-  "version": "5.9.2",
-  "lockfileVersion": 3,
-  "requires": true,
-  "packages": {
-    "": {
-      "name": "typescript",
-      "version": "5.9.2",
-      "license": "Apache-2.0",
-      "bin": {
-        "tsc": "bin/tsc",
-        "tsserver": "bin/tsserver"
-      },
-      "engines": {
-        "node": ">=14.17"
-      }
-    }
-  }
-}
diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
index df00837bcdc3..82d871005ba5 100644
--- a/pkgs/by-name/ty/typescript/package.nix
+++ b/pkgs/by-name/ty/typescript/package.nix
@@ -1,49 +1,27 @@
 {
   lib,
   buildNpmPackage,
-  fetchurl,
+  fetchFromGitHub,
   versionCheckHook,
-  writeShellApplication,
-  nodejs,
-  gnutar,
-  jq,
-  moreutils,
-  nix-update,
-  prefetch-npm-deps,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "typescript";
   version = "5.9.2";
 
-  # Prefer npmjs over the GitHub repository for source code.
-  # The TypeScript project typically publishes stable, versioned code to npmjs,
-  # whereas GitHub tags may sometimes include development versions.
-  # For example:
-  #   - https://github.com/microsoft/TypeScript/pull/61218#issuecomment-2911264050
-  #   - https://github.com/microsoft/TypeScript/pull/60150#issuecomment-2648791588, 5.8.3 includes this 5.9 breaking change
-  src = fetchurl {
-    url = "https://registry.npmjs.org/typescript/-/typescript-${finalAttrs.version}.tgz";
-    hash = "sha256-Z6O8gugiuPRfZTqA/DqXMNIyFNNsg7qF3X9avr7oIGI=";
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "TypeScript";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w37DtnNRs0OH4HRu/sb/h1US9am4aQ0nTkJnjKu457U=";
   };
 
-  # The upstream GitHub repository's package-lock.json differs from the package.json in the npmjs tarball.
-  # For example, package-lock.json for v5.8.3 defines TypeScript as version 5.9.0. Therefore, we should use our own package-lock.json file.
-  # These files are typically large due to devDependencies. Removing the devDependencies section is better, especially considering issue #327064.
-  #
-  # We've removed devDependencies from package-lock.json via updateScript to minimize its size.
-  # Now, we must also modify package.json to reflect this change.
-  # As TypeScript will then have no dependencies, place an empty node_modules directory.
-  postPatch = ''
-    ${lib.getExe jq} 'del(.devDependencies)' package.json | ${moreutils}/bin/sponge package.json
-    ln -s '${./package-lock.json}' package-lock.json
-    mkdir -p node_modules
-  '';
-
-  npmDepsHash = "sha256-dyN94wmEA/jtiJCsEs/MoDSd6AFsaq2r25a/FeuqQ5k=";
-  forceEmptyCache = true;
+  patches = [
+    ./disable-dprint-dstBundler.patch
+  ];
 
-  dontNpmBuild = true;
+  npmDepsHash = "sha256-6mgCLPy73xblP8ltikrKGHFmvQJncLetQWx32HqQ43U=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -53,23 +31,11 @@ buildNpmPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
 
   passthru = {
-    updateScript = lib.getExe (writeShellApplication {
-      name = "${finalAttrs.pname}-updater";
-      runtimeInputs = [
-        nodejs
-        gnutar
-        jq
-        nix-update
-        prefetch-npm-deps
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=^v([\\d.]+)$"
       ];
-      runtimeEnv = {
-        PNAME = finalAttrs.pname;
-        PKG_DIR = builtins.toString ./.;
-        FORCE_EMPTY_CACHE = "true";
-        OLD_NPM_DEPS_HASH = finalAttrs.npmDepsHash;
-      };
-      text = builtins.readFile ./update.bash;
-    });
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/ty/typescript/update.bash b/pkgs/by-name/ty/typescript/update.bash
deleted file mode 100644
index 0d8dbe522662..000000000000
--- a/pkgs/by-name/ty/typescript/update.bash
+++ /dev/null
@@ -1,23 +0,0 @@
-pkg_file="$PKG_DIR/package.nix"
-
-cd "$PKG_DIR"
-
-# Update lockfile
-rm ./package-lock.json
-version="$(npm view typescript version)"
-npm pack typescript
-tar xvf "typescript-${version}.tgz"
-# Minimize size of package-lock.json
-jq 'del(.devDependencies)' package/package.json > package.json
-npm install --package-lock-only
-rm -rf ./package ./package.json ./"typescript-${version}.tgz"
-NEW_NPM_DEPS_HASH=$(prefetch-npm-deps ./package-lock.json)
-cd -
-
-# Update version and src hash
-nix-update "$PNAME" --version "$version"
-
-# Update npmDepsHash
-pkg_body="$(<"$pkg_file")"
-pkg_body="${pkg_body//"$OLD_NPM_DEPS_HASH"/"$NEW_NPM_DEPS_HASH"}"
-echo "$pkg_body" >"$pkg_file"
