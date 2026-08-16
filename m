From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multi-scrobbler: 0.20.0, fix documentation build
Date: Sun, 16 Aug 2026 20:47:10 +0000
Message-ID: <553432.patch.68d51bde18e0@nixpkgs.nixlore.dev>
In-Reply-To: <553432@nixpkgs.nixlore.dev>
References: <553432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553432/commits/68d51bde18e05a2150fb76a20a84d709d271b013
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 doc/release-notes/rl-2611.section.md        |  2 +
 pkgs/by-name/mu/multi-scrobbler/package.nix | 67 +++++++++++++++++++--
 2 files changed, 64 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index d1121f9f0783..7caae82c5a07 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -93,6 +93,8 @@
 
 - `databricks-cli` has been updated from `0.290.2` to `1.x.x`, the first major release. OAuth tokens for interactive logins (`auth_type = databricks-cli`) are now stored in the OS-native secure store by default (Secret Service on Linux) instead of `~/.databricks/token-cache.json`; cached tokens from older versions are not migrated, so run `databricks auth login` once per profile after upgrading. To keep the previous file-backed storage, set `DATABRICKS_AUTH_STORAGE=plaintext` or add `auth_storage = plaintext` under `[__settings__]` in `~/.databrickscfg`. Additionally, the `vector_search_endpoints` DABs resource renamed `min_qps` to `target_qps` (and the `vector-search-endpoints` command renamed `--min-qps` to `--target-qps`). See the [upstream changelog](https://github.com/databricks/cli/blob/main/CHANGELOG.md) for details.
 
+- `multi-scrobbler` has been updated from 0.16.5 to 0.20.0. The new release migrates its database on startup and cannot be downgraded after that migration; back up the database before upgrading if you may need to return to an older release. See the [0.20.0 release notes](https://github.com/FoxxMD/multi-scrobbler/releases/tag/0.20.0).
+
 - `mermaid-cli` has been updated to 12.0.0, which changes default diagram themes and layouts.
   To keep the previous appearance, set `layout: dagre`, `theme: default`, and `look: classic` in the Mermaid configuration.
   The `--width` and `--height` options have been replaced by `--size`.
diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
index 93a8b23a61aa..37974d9cd0ef 100644
--- a/pkgs/by-name/mu/multi-scrobbler/package.nix
+++ b/pkgs/by-name/mu/multi-scrobbler/package.nix
@@ -2,28 +2,61 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchNpmDeps,
   makeWrapper,
   nodejs,
+  npmHooks,
   nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "multi-scrobbler";
-  version = "0.16.5";
+  version = "0.20.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "FoxxMD";
     repo = "multi-scrobbler";
     tag = finalAttrs.version;
-    hash = "sha256-EqJ265SGFlYGyxnKQciDPjATzznniKfEYbjYEDwjzMY=";
+    hash = "sha256-D5qU4cF647bB4kmjqnNSOoVoGaALtA/52cnjqDendfE=";
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-MAb7lzGv0dFRCHlxcFo51C7/YiSxcswfYr5NUfoR1jI=";
+  npmDepsHash = "sha256-EJfFbkxTqtvJX4GD0wbuALwxgY9UpE9oBV647dvNvN4=";
 
   nativeBuildInputs = [ makeWrapper ];
 
+  # The docsite's OG-image plugin needs sharp's native binary, whose install
+  # hook downloads platform-specific binaries.
+  postPatch = ''
+    config=docsite/docusaurus.config.ts
+    tmpConfig=$(mktemp)
+
+    awk '
+      /^    \[$/ { block = $0 ORS; inBlock = 1; next }
+      inBlock {
+        block = block $0 ORS
+        if ($0 ~ /^    \],$/) {
+          if (block !~ /@bony_chops\/docusaurus-og/) {
+            printf "%s", block
+          }
+          block = ""
+          inBlock = 0
+          next
+        }
+        next
+      }
+      { print }
+    ' "$config" > "$tmpConfig"
+
+    if ! grep -q "@bony_chops/docusaurus-og" "$config" || grep -q "@bony_chops/docusaurus-og" "$tmpConfig"; then
+      echo "Could not remove docsite OG-image plugin config" >&2
+      exit 1
+    fi
+
+    mv "$tmpConfig" "$config"
+  '';
+
   # A storybook devDependency refuses to install outside of pnpm, and native
   # modules aren't needed regardless.
   npmRebuildFlags = [ "--ignore-scripts" ];
@@ -31,6 +64,19 @@ buildNpmPackage (finalAttrs: {
   # npm's --ignore-scripts skips patch-package too.
   preBuild = ''
     node_modules/.bin/patch-package
+
+    # Both invocations write their writable npm cache to
+    # the same $TMPDIR/cache
+    rm -rf "$TMPDIR/cache"
+    (
+      source ${npmHooks.npmConfigHook}/nix-support/setup-hook
+      npmRoot=docsite npmDeps=${finalAttrs.passthru.docsiteNpmDeps} npmConfigHook
+    )
+    (cd docsite && node_modules/.bin/patch-package)
+
+    npm run -s schema:docs
+    npm run -s openapi:docs
+    (cd docsite && CI=true npm run -s build)
   '';
 
   npmBuildScript = "build:frontend";
@@ -38,8 +84,10 @@ buildNpmPackage (finalAttrs: {
   postInstall = ''
     npmPkgDir="$out/lib/node_modules/${finalAttrs.pname}"
 
-    # dist/ is gitignored; npm pack omits.
+    # dist/ and docsite/build/ are gitignored; npm pack omits both.
     cp -r dist "$npmPkgDir/dist"
+    mkdir -p "$npmPkgDir/docsite"
+    cp -r docsite/build "$npmPkgDir/docsite/build"
 
     # node refuses type-stripping for any file under a "node_modules"
     pkgDir="$out/libexec/${finalAttrs.pname}"
@@ -56,7 +104,16 @@ buildNpmPackage (finalAttrs: {
       --chdir "$pkgDir"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+
+    docsiteNpmDeps = fetchNpmDeps {
+      name = "multi-scrobbler-docsite-npm-deps";
+      src = "${finalAttrs.src}/docsite";
+      fetcherVersion = finalAttrs.npmDepsFetcherVersion;
+      hash = "sha256-vs6C/I5NHMYlI09UNozr2SVnzZqMGfs8Aup9JoBOYhc=";
+    };
+  };
 
   meta = {
     description = "Scrobble music from many sources to many clients";
