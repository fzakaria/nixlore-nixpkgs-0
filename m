From: "RustyNova" <rusty.nova.jsb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] multi-scrobbler: fix documentation build
Date: Fri, 16 Oct 2026 08:11:07 +0000
Message-ID: <574753.patch.3e62e82804cf@nixpkgs.nixlore.dev>
In-Reply-To: <574753@nixpkgs.nixlore.dev>
References: <574753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574753/commits/3e62e82804cf799789b60c2e69cb0654da15cd14
X-GitHub-Login: RustyNova016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md        |  2 +
 pkgs/by-name/mu/multi-scrobbler/package.nix | 66 ++++++++++++++++++++-
 2 files changed, 65 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 333747d6a40d..e59be3abe773 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -285,6 +285,8 @@
 
 - `hostapd` was upgraded to version 2.12+, which moves move supported, basic, and beacon transmission rate configuration to be at BSS level instead of per-radio for all BSSs. Refer to the [upstream example config](https://git.w1.fi/cgit/hostap/plain/hostapd/hostapd.conf) for details.
 
+- `multi-scrobbler` has been updated from 0.16.5 to 0.20.0. The new release migrates its database on startup and cannot be downgraded after that migration; back up the database before upgrading if you may need to return to an older release. See the [0.20.0 release notes](https://github.com/FoxxMD/multi-scrobbler/releases/tag/0.20.0).
+
 - `pnpm_10` was upgraded to version 10.34.1+, which introduced stricter integrity checks. If you encounter `ERR_PNPM_MISSING_TARBALL_INTEGRITY`, you can fall back to the older `pnpm_10_34_0`.
 
 - `buildMozillaMach` is now using `enable<feature>` and `with<dependency>`
diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
index d71dc4da62f6..ad464e376b82 100644
--- a/pkgs/by-name/mu/multi-scrobbler/package.nix
+++ b/pkgs/by-name/mu/multi-scrobbler/package.nix
@@ -2,8 +2,10 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchNpmDeps,
   makeWrapper,
   nodejs,
+  npmHooks,
   nix-update-script,
 }:
 
@@ -24,6 +26,37 @@ buildNpmPackage (finalAttrs: {
 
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
@@ -70,7 +127,10 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/FoxxMD/multi-scrobbler";
     changelog = "https://github.com/FoxxMD/multi-scrobbler/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ philocalyst RustyNova ];
+    maintainers = with lib.maintainers; [
+      philocalyst
+      RustyNova
+    ];
     mainProgram = "multi-scrobbler";
     platforms = lib.platforms.unix;
   };
