From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] fetchPnpmDeps,pnpmConfigHook: move to top-level attribute
Date: Tue, 09 Dec 2025 23:00:36 +0000
Message-ID: <469437.patch.d925565179c8@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437/commits/d925565179c8ca824dd3436f311476341ffc2fcc
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move pnpm.{fetchDeps,configHook} to fetchPnpmDeps and pnpmConfigHook
respectively. Also adds aliases to the former package-level attributes.

Additionally, pnpmConfigHook does not propagate pnpm anymore, to make
changing pnpm versions easier.

This brings pnpm in line with the other Node.js/JavaScript tooling in
nixpkgs.

This doesn't cause any rebuilds.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../javascript.section.md                     | 103 ++++++---
 doc/release-notes/rl-2605.section.md          |   2 +
 .../node/fetch-pnpm-deps/default.nix          | 202 +++++++++++++++++
 .../node/fetch-pnpm-deps/pnpm-config-hook.sh  |  99 +++++++++
 .../node/fetch-pnpm-deps/serve.nix            |  44 ++++
 .../tools/pnpm/fetch-deps/default.nix         | 204 ------------------
 .../tools/pnpm/fetch-deps/pnpm-config-hook.sh |  92 --------
 .../tools/pnpm/fetch-deps/serve.nix           |  44 ----
 pkgs/development/tools/pnpm/generic.nix       |  19 +-
 pkgs/top-level/all-packages.nix               |   5 +
 10 files changed, 436 insertions(+), 378 deletions(-)
 create mode 100644 pkgs/build-support/node/fetch-pnpm-deps/default.nix
 create mode 100644 pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
 create mode 100644 pkgs/build-support/node/fetch-pnpm-deps/serve.nix
 delete mode 100644 pkgs/development/tools/pnpm/fetch-deps/default.nix
 delete mode 100644 pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
 delete mode 100644 pkgs/development/tools/pnpm/fetch-deps/serve.nix

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index f85a416fee86..3af4d1d86099 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -327,16 +327,17 @@ See `node2nix` [docs](https://github.com/svanderburg/node2nix) for more info.
 
 ### pnpm {#javascript-pnpm}
 
-Pnpm is available as the top-level package `pnpm`. Additionally, there are variants pinned to certain major versions, like `pnpm_8` and `pnpm_9`, which support different sets of lock file versions.
+pnpm is available as the top-level package `pnpm`. Additionally, there are variants pinned to certain major versions, like `pnpm_8`, `pnpm_9` and `pnpm_10`, which support different sets of lock file versions.
 
-When packaging an application that includes a `pnpm-lock.yaml`, you need to fetch the pnpm store for that project using a fixed-output-derivation. The functions `pnpm_8.fetchDeps` and `pnpm_9.fetchDeps` can create this pnpm store derivation. In conjunction, the setup hooks `pnpm_8.configHook` and `pnpm_9.configHook` will prepare the build environment to install the pre-fetched dependencies store. Here is an example for a package that contains `package.json` and a `pnpm-lock.yaml` files using the above `pnpm_` attributes:
+When packaging an application that includes a `pnpm-lock.yaml`, you need to fetch the pnpm store for that project using a fixed-output-derivation. The function `fetchPnpmDeps` can create this pnpm store derivation. In conjunction, the setup hook `pnpmConfigHook` will prepare the build environment to install the pre-fetched dependencies store. Here is an example for a package that contains `package.json` and a `pnpm-lock.yaml` files using the fetcher and setup hook above:
 
 ```nix
 {
-  stdenv,
+  fetchPnpmDeps,
   nodejs,
-  # This is pinned as { pnpm = pnpm_9; }
   pnpm,
+  pnpmConfigHook,
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -348,11 +349,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    nodejs
-    pnpm.configHook
+    nodejs # in case scripts are run outside of a pnpm call
+    pnpmConfigHook
+    pnpm # At least required by pnpmConfigHook, if not other (custom) phases
   ];
 
-  pnpmDeps = pnpm.fetchDeps {
+  pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 3;
     hash = "...";
@@ -360,33 +362,68 @@ stdenv.mkDerivation (finalAttrs: {
 })
 ```
 
-NOTE: It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_8` or `pnpm_9`), to increase future reproducibility. It might also be required to use an older version if the package needs support for a certain lock file version.
+It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_9` or `pnpm_10`), to increase future reproducibility. It might also be required to use an older version if the package needs support for a certain lock file version. To do so, you can pass the `pnpm` argument to `fetchPnpmDeps` and override the `pnpm` arg in `pnpmConfigHook`. Here are the changes in the example above to use a pinned pnpm version:
+
+<!-- TODO: Does splicing still work when overriding in nativeBuildInputs here? -->
+
+```diff
+ {
+   fetchPnpmDeps,
+   nodejs,
+-  pnpm,
++  pnpm_10,
+   pnpmConfigHook,
+   stdenv,
+ }:
++let
++  # Optionally override pnpm to use a custom nodejs version
++  # Make sure that the same nodejs version is referenced in nativeBuildInputs
++  # pnpm = pnpm_10.override { nodejs = nodejs_20; };
++in
+ stdenv.mkDerivation (finalAttrs: {
+   pname = "foo";
+   version = "0-unstable-1980-01-01";
+
+   src = {
+     #...
+   };
+
+   nativeBuildInputs = [
+     nodejs # in case scripts are run outside of a pnpm call
+     pnpmConfigHook
+-    pnpm # At least required by pnpmConfigHook, if not other (custom) phases
++    pnpm_10 # At least required by pnpmConfigHook, if not other (custom) phases
+   ];
+
+   pnpmDeps = fetchPnpmDeps {
+     inherit (finalAttrs) pname version src;
++    pnpm = pnpm_10;
+     fetcherVersion = 3;
+     hash = "...";
+   };
+ })
+```
 
 In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `finalAttrs.patches` to the function as well (i.e., `inherit (finalAttrs) patches`.
 
-`pnpm.configHook` supports adding additional `pnpm install` flags via `pnpmInstallFlags` which can be set to a Nix string array:
+`pnpmConfigHook` supports adding additional `pnpm install` flags via `pnpmInstallFlags` which can be set to a Nix string array:
 
 ```nix
-{ pnpm }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "foo";
-  version = "0-unstable-1980-01-01";
-
-  src = {
+{
+  # ...
+  pnpmDeps = fetchPnpmDeps {
     # ...
+    inherit (finalAttrs) pnpmInstallFlags;
   };
 
   pnpmInstallFlags = [ "--shamefully-hoist" ];
-
-  pnpmDeps = pnpm.fetchDeps { inherit (finalAttrs) pnpmInstallFlags; };
-})
+}
 ```
 
 #### Dealing with `sourceRoot` {#javascript-pnpm-sourceRoot}
 
-If the pnpm project is in a subdirectory, you can just define `sourceRoot` or `setSourceRoot` for `fetchDeps`.
-If `sourceRoot` is different between the parent derivation and `fetchDeps`, you will have to set `pnpmRoot` to effectively be the same location as it is in `fetchDeps`.
+If the pnpm project is in a subdirectory, you can just define `sourceRoot` or `setSourceRoot` for `fetchPnpmDeps`.
+If `sourceRoot` is different between the parent derivation and `fetchPnpmDeps`, you will have to set `pnpmRoot` to effectively be the same location as it is in `fetchPnpmDeps`.
 
 Assuming the following directory structure, we can define `sourceRoot` and `pnpmRoot` as follows:
 
@@ -402,7 +439,7 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
 ```nix
 {
   # ...
-  pnpmDeps = pnpm.fetchDeps {
+  pnpmDeps = fetchPnpmDeps {
     # ...
     sourceRoot = "${finalAttrs.src.name}/frontend";
   };
@@ -414,7 +451,7 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
 
 #### PNPM Workspaces {#javascript-pnpm-workspaces}
 
-If you need to use a PNPM workspace for your project, then set `pnpmWorkspaces = [ "<workspace project name 1>" "<workspace project name 2>" ]`, etc, in your `pnpm.fetchDeps` call,
+If you need to use a PNPM workspace for your project, then set `pnpmWorkspaces = [ "<workspace project name 1>" "<workspace project name 2>" ]`, etc, in your `fetchPnpmDeps` call,
 which will make PNPM only install dependencies for those workspace packages.
 
 For example:
@@ -423,14 +460,14 @@ For example:
 {
   # ...
   pnpmWorkspaces = [ "@astrojs/language-server" ];
-  pnpmDeps = pnpm.fetchDeps {
-    inherit (finalAttrs) pnpmWorkspaces;
+  pnpmDeps = fetchPnpmDeps {
     #...
+    inherit (finalAttrs) pnpmWorkspaces;
   };
 }
 ```
 
-The above would make `pnpm.fetchDeps` call only install dependencies for the `@astrojs/language-server` workspace package.
+The above would make `fetchPnpmDeps` call only install dependencies for the `@astrojs/language-server` workspace package.
 Note that you do not need to set `sourceRoot` to make this work.
 
 Usually, in such cases, you'd want to use `pnpm --filter=<pnpm workspace name> build` to build your project, as `npmHooks.npmBuildHook` probably won't work. A `buildPhase` based on the following example will probably fit most workspace projects:
@@ -457,23 +494,23 @@ set `prePnpmInstall` to the right commands to run. For example:
   prePnpmInstall = ''
     pnpm config set dedupe-peer-dependents false
   '';
-  pnpmDeps = pnpm.fetchDeps {
+  pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) prePnpmInstall;
     # ...
   };
 }
 ```
 
-In this example, `prePnpmInstall` will be run by both `pnpm.configHook` and by the `pnpm.fetchDeps` builder.
+In this example, `prePnpmInstall` will be run by both `pnpmConfigHook` and by the `fetchPnpmDeps` builder.
 
-#### PNPM `fetcherVersion` {#javascript-pnpm-fetcherVersion}
+#### pnpm `fetcherVersion` {#javascript-pnpm-fetcherVersion}
 
-This is the version of the output of `pnpm.fetchDeps`, if you haven't set it already, you can use `1` with your current hash:
+This is the version of the output of `fetchPnpmDeps`, if you haven't set it already, you can use `1` with your current hash:
 
 ```nix
 {
   # ...
-  pnpmDeps = pnpm.fetchDeps {
+  pnpmDeps = fetchPnpmDeps {
     # ...
     fetcherVersion = 1;
     hash = "..."; # you can use your already set hash here
@@ -486,7 +523,7 @@ After upgrading to a newer `fetcherVersion`, you need to regenerate the hash:
 ```nix
 {
   # ...
-  pnpmDeps = pnpm.fetchDeps {
+  pnpmDeps = fetchPnpmDeps {
     # ...
     fetcherVersion = 2;
     hash = "..."; # clear this hash and generate a new one
@@ -494,7 +531,7 @@ After upgrading to a newer `fetcherVersion`, you need to regenerate the hash:
 }
 ```
 
-This variable ensures that we can make changes to the output of `pnpm.fetchDeps` without breaking existing hashes.
+This variable ensures that we can make changes to the output of `fetchPnpmDeps` without breaking existing hashes.
 Changes can include workarounds or bug fixes to existing PNPM issues.
 
 ##### Version history {#javascript-pnpm-fetcherVersion-versionHistory}
diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 40a0566a9f8e..2314f939b856 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -54,6 +54,8 @@
   If your SQLite database is corrupted, the migration might fail and require [manual intervention](https://github.com/louislam/uptime-kuma/issues/5281).
   See the [migration guide](https://github.com/louislam/uptime-kuma/wiki/Migration-From-v1-To-v2) for more information.
 
+- `fetchPnpmDeps` and `pnpmConfigHook` were added as top-level attributes, replacing the now deprecated `pnpm.fetchDeps` and `pnpm.configHook` attributes.
+
 - Added `dell-bios-fan-control` package and service.
 
 - We now use the upstream wrapper script for Gradle, supporting both the `JAVA_HOME` and `GRADLE_OPTS` environment variables.
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
new file mode 100644
index 000000000000..5bd934bdd6ab
--- /dev/null
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -0,0 +1,202 @@
+{
+  lib,
+  stdenvNoCC,
+  callPackage,
+  jq,
+  moreutils,
+  cacert,
+  makeSetupHook,
+  pnpm,
+  yq,
+  zstd,
+}:
+let
+  pnpmLatest = pnpm;
+
+  supportedFetcherVersions = [
+    1 # First version. Here to preserve backwards compatibility
+    2 # Ensure consistent permissions. See https://github.com/NixOS/nixpkgs/pull/422975
+    3 # Build a reproducible tarball. See https://github.com/NixOS/nixpkgs/pull/469950
+  ];
+in
+{
+  fetchPnpmDeps = lib.makeOverridable (
+    {
+      hash ? "",
+      pname,
+      pnpm ? pnpmLatest,
+      pnpmWorkspaces ? [ ],
+      prePnpmInstall ? "",
+      pnpmInstallFlags ? [ ],
+      fetcherVersion ? null,
+      ...
+    }@args:
+    let
+      args' = removeAttrs args [
+        "hash"
+        "pname"
+      ];
+      hash' =
+        if hash != "" then
+          { outputHash = hash; }
+        else
+          {
+            outputHash = "";
+            outputHashAlgo = "sha256";
+          };
+
+      filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
+    in
+    # pnpmWorkspace was deprecated, so throw if it's used.
+    assert (lib.throwIf (args ? pnpmWorkspace)
+      "fetchPnpmDeps: `pnpmWorkspace` is no longer supported, please migrate to `pnpmWorkspaces`."
+    ) true;
+
+    assert (lib.throwIf (fetcherVersion == null)
+      "fetchPnpmDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
+    ) true;
+
+    assert (lib.throwIf (!(builtins.elem fetcherVersion supportedFetcherVersions))
+      "fetchPnpmDeps `fetcherVersion` is not set to a supported value (${lib.concatStringsSep ", " (map toString supportedFetcherVersions)}), see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
+    ) true;
+
+    stdenvNoCC.mkDerivation (
+      finalAttrs:
+      (
+        args'
+        // {
+          name = "${pname}-pnpm-deps";
+
+          nativeBuildInputs = [
+            cacert
+            jq
+            moreutils
+            pnpm # from args
+            yq
+            zstd
+          ];
+
+          impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ];
+
+          installPhase = ''
+            runHook preInstall
+
+            lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
+            if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
+              echo "ERROR: lockfileVersion $lockfileVersion in pnpm-lock.yaml is too new for the provided pnpm version ${lib.versions.major pnpm.version}!"
+              exit 1
+            fi
+
+            export HOME=$(mktemp -d)
+
+            # For fetcherVersion < 3, the pnpm store files are placed directly into $out.
+            # For fetcherVersion >= 3, it is bundled into a compressed tarball within $out,
+            # without distributing the uncompressed store files.
+            if [[ ${toString fetcherVersion} -ge 3 ]]; then
+              mkdir $out
+              storePath=$(mktemp -d)
+            else
+              storePath=$out
+            fi
+
+            # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
+            # any pnpm command would fail in that directory, the following disables this
+            pushd ..
+            pnpm config set manage-package-manager-versions false
+            popd
+
+            pnpm config set store-dir $storePath
+            # Some packages produce platform dependent outputs. We do not want to cache those in the global store
+            pnpm config set side-effects-cache false
+            # As we pin pnpm versions, we don't really care about updates
+            pnpm config set update-notifier false
+            # Run any additional pnpm configuration commands that users provide.
+            ${prePnpmInstall}
+            # pnpm is going to warn us about using --force
+            # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
+            pnpm install \
+                --force \
+                --ignore-scripts \
+                ${lib.escapeShellArgs filterFlags} \
+                ${lib.escapeShellArgs pnpmInstallFlags} \
+                --registry="$NIX_NPM_REGISTRY" \
+                --frozen-lockfile
+
+            # Store newer fetcherVersion in case pnpm.configHook also needs it
+            if [[ ${toString fetcherVersion} -gt 1 ]]; then
+              echo ${toString fetcherVersion} > $out/.fetcher-version
+            fi
+
+            runHook postInstall
+          '';
+
+          fixupPhase = ''
+            runHook preFixup
+
+            # Remove timestamp and sort the json files
+            rm -rf $storePath/{v3,v10}/tmp
+            for f in $(find $storePath -name "*.json"); do
+              jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
+            done
+
+            # Ensure consistent permissions
+            # NOTE: For reasons not yet fully understood, pnpm might create files with
+            # inconsistent permissions, for example inside the ubuntu-24.04
+            # github actions runner.
+            # To ensure stable derivations, we need to set permissions
+            # consistently, namely:
+            # * All files with `-exec` suffix have 555.
+            # * All other files have 444.
+            # * All folders have 555.
+            # See https://github.com/NixOS/nixpkgs/pull/350063
+            # See https://github.com/NixOS/nixpkgs/issues/422889
+            if [[ ${toString fetcherVersion} -ge 2 ]]; then
+              find $storePath -type f -name "*-exec" -print0 | xargs -0 chmod 555
+              find $storePath -type f -not -name "*-exec" -print0 | xargs -0 chmod 444
+              find $storePath -type d -print0 | xargs -0 chmod 555
+            fi
+
+            if [[ ${toString fetcherVersion} -ge 3 ]]; then
+              (
+                cd $storePath
+
+                # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
+                tar --sort=name \
+                  --mtime="@$SOURCE_DATE_EPOCH" \
+                  --owner=0 --group=0 --numeric-owner \
+                  --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
+                  --zstd -cf $out/pnpm-store.tar.zst .
+              )
+            fi
+
+            runHook postFixup
+          '';
+
+          passthru = {
+            inherit fetcherVersion;
+            serve = callPackage ./serve.nix {
+              inherit pnpm; # from args
+              pnpmDeps = finalAttrs.finalPackage;
+            };
+          };
+
+          dontConfigure = true;
+          dontBuild = true;
+          outputHashMode = "recursive";
+        }
+        // hash'
+      )
+    )
+  );
+
+  pnpmConfigHook = makeSetupHook {
+    name = "pnpm-config-hook";
+    propagatedBuildInputs = [
+      zstd
+    ];
+    substitutions = {
+      npmArch = stdenvNoCC.targetPlatform.node.arch;
+      npmPlatform = stdenvNoCC.targetPlatform.node.platform;
+    };
+  } ./pnpm-config-hook.sh;
+}
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
new file mode 100644
index 000000000000..66ea5026d72c
--- /dev/null
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
@@ -0,0 +1,99 @@
+# shellcheck shell=bash
+
+pnpmConfigHook() {
+    echo "Executing pnpmConfigHook"
+
+    if [ -n "${pnpmRoot-}" ]; then
+      pushd "$pnpmRoot"
+    fi
+
+    if [ -z "${pnpmDeps-}" ]; then
+      echo "Error: 'pnpmDeps' must be set when using pnpmConfigHook."
+      exit 1
+    fi
+
+    if ! command -v "pnpm" &> /dev/null; then
+      echo "Error: 'pnpm' binary not found in PATH. Consider adding 'pkgs.pnpm' to 'nativeBuildInputs'." >&2
+      exit 1
+    fi
+
+    echo "Found 'pnpm' with version '$(pnpm --version)'"
+
+    fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version" || echo 1)
+
+    echo "Using fetcherVersion: $fetcherVersion"
+
+    echo "Configuring pnpm store"
+
+    export HOME=$(mktemp -d)
+    export STORE_PATH=$(mktemp -d)
+    export npm_config_arch="@npmArch@"
+    export npm_config_platform="@npmPlatform@"
+
+    if [[ $fetcherVersion -ge 3 ]]; then
+      tar --zstd -xf "$pnpmDeps/pnpm-store.tar.zst" -C "$STORE_PATH"
+    else
+      cp -Tr "$pnpmDeps" "$STORE_PATH"
+    fi
+
+    chmod -R +w "$STORE_PATH"
+
+
+    # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
+    # any pnpm command would fail in that directory, the following disables this
+    pushd ..
+    pnpm config set manage-package-manager-versions false
+    popd
+
+    pnpm config set store-dir "$STORE_PATH"
+
+    # Prevent hard linking on file systems without clone support.
+    # See: https://pnpm.io/settings#packageimportmethod
+    pnpm config set package-import-method clone-or-copy
+
+    if [[ -n "$pnpmWorkspace" ]]; then
+        echo "'pnpmWorkspace' is deprecated, please migrate to 'pnpmWorkspaces'."
+        exit 2
+    fi
+
+    echo "Installing dependencies"
+    if [[ -n "$pnpmWorkspaces" ]]; then
+        local IFS=" "
+        for ws in $pnpmWorkspaces; do
+            pnpmInstallFlags+=("--filter=$ws")
+        done
+    fi
+
+    runHook prePnpmInstall
+
+    if ! pnpm install \
+        --offline \
+        --ignore-scripts \
+        "${pnpmInstallFlags[@]}" \
+        --frozen-lockfile
+    then
+        echo
+        echo "ERROR: pnpm failed to install dependencies"
+        echo
+        echo "If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:"
+        echo '1. Set pnpmDeps.hash to "" (empty string)'
+        echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+        echo "3. Copy the 'got: sha256-' value back into the pnpmDeps.hash field"
+        echo
+
+        exit 1
+    fi
+
+
+    echo "Patching scripts"
+
+    patchShebangs node_modules/{*,.*}
+
+    if [ -n "${pnpmRoot-}" ]; then
+      popd
+    fi
+
+    echo "Finished pnpmConfigHook"
+}
+
+postConfigureHooks+=(pnpmConfigHook)
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/serve.nix b/pkgs/build-support/node/fetch-pnpm-deps/serve.nix
new file mode 100644
index 000000000000..9aa5d380a0cd
--- /dev/null
+++ b/pkgs/build-support/node/fetch-pnpm-deps/serve.nix
@@ -0,0 +1,44 @@
+{
+  writeShellApplication,
+  pnpm,
+  pnpmDeps,
+  zstd,
+}:
+
+writeShellApplication {
+  name = "serve-pnpm-store";
+
+  runtimeInputs = [
+    pnpm
+    zstd
+  ];
+
+  text = ''
+    storePath=$(mktemp -d)
+
+    fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version" || echo 1)
+
+    clean() {
+      echo "Cleaning up temporary store at '$storePath'..."
+
+      rm -rf "$storePath"
+    }
+
+    echo "Copying pnpm store '${pnpmDeps}' to temporary store..."
+
+    if [[ $fetcherVersion -ge 3 ]]; then
+      tar --zstd -xf "${pnpmDeps}/pnpm-store.tar.zst" -C "$storePath"
+    else
+      cp -Tr "${pnpmDeps}" "$storePath"
+    fi
+
+    chmod -R +w "$storePath"
+
+    echo "Run 'pnpm install --store-dir \"$storePath\"' to install packages from this store."
+
+    trap clean EXIT
+
+    pnpm server start \
+      --store-dir "$storePath"
+  '';
+}
diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
deleted file mode 100644
index 4fb7c6d6d736..000000000000
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ /dev/null
@@ -1,204 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  callPackage,
-  jq,
-  moreutils,
-  cacert,
-  makeSetupHook,
-  pnpm,
-  yq,
-  zstd,
-}:
-
-let
-  pnpm' = pnpm;
-
-  supportedFetcherVersions = [
-    1 # First version. Here to preserve backwards compatibility
-    2 # Ensure consistent permissions. See https://github.com/NixOS/nixpkgs/pull/422975
-    3 # Build a reproducible tarball. See https://github.com/NixOS/nixpkgs/pull/469950
-  ];
-in
-{
-  fetchDeps = lib.makeOverridable (
-    {
-      hash ? "",
-      pname,
-      pnpm ? pnpm',
-      pnpmWorkspaces ? [ ],
-      prePnpmInstall ? "",
-      pnpmInstallFlags ? [ ],
-      fetcherVersion ? null,
-      ...
-    }@args:
-    let
-      args' = removeAttrs args [
-        "hash"
-        "pname"
-      ];
-      hash' =
-        if hash != "" then
-          { outputHash = hash; }
-        else
-          {
-            outputHash = "";
-            outputHashAlgo = "sha256";
-          };
-
-      filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
-    in
-    # pnpmWorkspace was deprecated, so throw if it's used.
-    assert (lib.throwIf (args ? pnpmWorkspace)
-      "pnpm.fetchDeps: `pnpmWorkspace` is no longer supported, please migrate to `pnpmWorkspaces`."
-    ) true;
-
-    assert (lib.throwIf (fetcherVersion == null)
-      "pnpm.fetchDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
-    ) true;
-
-    assert (lib.throwIf (!(builtins.elem fetcherVersion supportedFetcherVersions))
-      "pnpm.fetchDeps `fetcherVersion` is not set to a supported value (${lib.concatStringsSep ", " (map toString supportedFetcherVersions)}), see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
-    ) true;
-
-    stdenvNoCC.mkDerivation (
-      finalAttrs:
-      (
-        args'
-        // {
-          name = "${pname}-pnpm-deps";
-
-          nativeBuildInputs = [
-            cacert
-            jq
-            moreutils
-            args.pnpm or pnpm'
-            yq
-            zstd
-          ];
-
-          impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ];
-
-          installPhase = ''
-            runHook preInstall
-
-            lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
-            if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
-              echo "ERROR: lockfileVersion $lockfileVersion in pnpm-lock.yaml is too new for the provided pnpm version ${lib.versions.major pnpm.version}!"
-              exit 1
-            fi
-
-            export HOME=$(mktemp -d)
-
-            # For fetcherVersion < 3, the pnpm store files are placed directly into $out.
-            # For fetcherVersion >= 3, it is bundled into a compressed tarball within $out,
-            # without distributing the uncompressed store files.
-            if [[ ${toString fetcherVersion} -ge 3 ]]; then
-              mkdir $out
-              storePath=$(mktemp -d)
-            else
-              storePath=$out
-            fi
-
-            # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
-            # any pnpm command would fail in that directory, the following disables this
-            pushd ..
-            pnpm config set manage-package-manager-versions false
-            popd
-
-            pnpm config set store-dir $storePath
-            # Some packages produce platform dependent outputs. We do not want to cache those in the global store
-            pnpm config set side-effects-cache false
-            # As we pin pnpm versions, we don't really care about updates
-            pnpm config set update-notifier false
-            # Run any additional pnpm configuration commands that users provide.
-            ${prePnpmInstall}
-            # pnpm is going to warn us about using --force
-            # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
-            pnpm install \
-                --force \
-                --ignore-scripts \
-                ${lib.escapeShellArgs filterFlags} \
-                ${lib.escapeShellArgs pnpmInstallFlags} \
-                --registry="$NIX_NPM_REGISTRY" \
-                --frozen-lockfile
-
-            # Store newer fetcherVersion in case pnpm.configHook also needs it
-            if [[ ${toString fetcherVersion} -gt 1 ]]; then
-              echo ${toString fetcherVersion} > $out/.fetcher-version
-            fi
-
-            runHook postInstall
-          '';
-
-          fixupPhase = ''
-            runHook preFixup
-
-            # Remove timestamp and sort the json files
-            rm -rf $storePath/{v3,v10}/tmp
-            for f in $(find $storePath -name "*.json"); do
-              jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
-            done
-
-            # Ensure consistent permissions
-            # NOTE: For reasons not yet fully understood, pnpm might create files with
-            # inconsistent permissions, for example inside the ubuntu-24.04
-            # github actions runner.
-            # To ensure stable derivations, we need to set permissions
-            # consistently, namely:
-            # * All files with `-exec` suffix have 555.
-            # * All other files have 444.
-            # * All folders have 555.
-            # See https://github.com/NixOS/nixpkgs/pull/350063
-            # See https://github.com/NixOS/nixpkgs/issues/422889
-            if [[ ${toString fetcherVersion} -ge 2 ]]; then
-              find $storePath -type f -name "*-exec" -print0 | xargs -0 chmod 555
-              find $storePath -type f -not -name "*-exec" -print0 | xargs -0 chmod 444
-              find $storePath -type d -print0 | xargs -0 chmod 555
-            fi
-
-            if [[ ${toString fetcherVersion} -ge 3 ]]; then
-              (
-                cd $storePath
-
-                # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
-                tar --sort=name \
-                  --mtime="@$SOURCE_DATE_EPOCH" \
-                  --owner=0 --group=0 --numeric-owner \
-                  --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
-                  --zstd -cf $out/pnpm-store.tar.zst .
-              )
-            fi
-
-            runHook postFixup
-          '';
-
-          passthru = {
-            inherit fetcherVersion;
-            serve = callPackage ./serve.nix {
-              pnpm = args.pnpm or pnpm';
-              pnpmDeps = finalAttrs.finalPackage;
-            };
-          };
-
-          dontConfigure = true;
-          dontBuild = true;
-          outputHashMode = "recursive";
-        }
-        // hash'
-      )
-    )
-  );
-
-  configHook = makeSetupHook {
-    name = "pnpm-config-hook";
-    propagatedBuildInputs = [
-      pnpm
-      zstd
-    ];
-    substitutions = {
-      npmArch = stdenvNoCC.targetPlatform.node.arch;
-      npmPlatform = stdenvNoCC.targetPlatform.node.platform;
-    };
-  } ./pnpm-config-hook.sh;
-}
diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
deleted file mode 100644
index 2532e5d465c1..000000000000
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ /dev/null
@@ -1,92 +0,0 @@
-# shellcheck shell=bash
-
-pnpmConfigHook() {
-    echo "Executing pnpmConfigHook"
-
-    if [ -n "${pnpmRoot-}" ]; then
-      pushd "$pnpmRoot"
-    fi
-
-    if [ -z "${pnpmDeps-}" ]; then
-      echo "Error: 'pnpmDeps' must be set when using pnpmConfigHook."
-      exit 1
-    fi
-
-    fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version" || echo 1)
-
-    echo "Using fetcherVersion: $fetcherVersion"
-
-    echo "Configuring pnpm store"
-
-    export HOME=$(mktemp -d)
-    export STORE_PATH=$(mktemp -d)
-    export npm_config_arch="@npmArch@"
-    export npm_config_platform="@npmPlatform@"
-
-    if [[ $fetcherVersion -ge 3 ]]; then
-      tar --zstd -xf "$pnpmDeps/pnpm-store.tar.zst" -C "$STORE_PATH"
-    else
-      cp -Tr "$pnpmDeps" "$STORE_PATH"
-    fi
-
-    chmod -R +w "$STORE_PATH"
-
-
-    # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
-    # any pnpm command would fail in that directory, the following disables this
-    pushd ..
-    pnpm config set manage-package-manager-versions false
-    popd
-
-    pnpm config set store-dir "$STORE_PATH"
-
-    # Prevent hard linking on file systems without clone support.
-    # See: https://pnpm.io/settings#packageimportmethod
-    pnpm config set package-import-method clone-or-copy
-
-    if [[ -n "$pnpmWorkspace" ]]; then
-        echo "'pnpmWorkspace' is deprecated, please migrate to 'pnpmWorkspaces'."
-        exit 2
-    fi
-
-    echo "Installing dependencies"
-    if [[ -n "$pnpmWorkspaces" ]]; then
-        local IFS=" "
-        for ws in $pnpmWorkspaces; do
-            pnpmInstallFlags+=("--filter=$ws")
-        done
-    fi
-
-    runHook prePnpmInstall
-
-    if ! pnpm install \
-        --offline \
-        --ignore-scripts \
-        "${pnpmInstallFlags[@]}" \
-        --frozen-lockfile
-    then
-        echo
-        echo "ERROR: pnpm failed to install dependencies"
-        echo
-        echo "If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:"
-        echo '1. Set pnpmDeps.hash to "" (empty string)'
-        echo "2. Build the derivation and wait for it to fail with a hash mismatch"
-        echo "3. Copy the 'got: sha256-' value back into the pnpmDeps.hash field"
-        echo
-
-        exit 1
-    fi
-
-
-    echo "Patching scripts"
-
-    patchShebangs node_modules/{*,.*}
-
-    if [ -n "${pnpmRoot-}" ]; then
-      popd
-    fi
-
-    echo "Finished pnpmConfigHook"
-}
-
-postConfigureHooks+=(pnpmConfigHook)
diff --git a/pkgs/development/tools/pnpm/fetch-deps/serve.nix b/pkgs/development/tools/pnpm/fetch-deps/serve.nix
deleted file mode 100644
index 9aa5d380a0cd..000000000000
--- a/pkgs/development/tools/pnpm/fetch-deps/serve.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  writeShellApplication,
-  pnpm,
-  pnpmDeps,
-  zstd,
-}:
-
-writeShellApplication {
-  name = "serve-pnpm-store";
-
-  runtimeInputs = [
-    pnpm
-    zstd
-  ];
-
-  text = ''
-    storePath=$(mktemp -d)
-
-    fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version" || echo 1)
-
-    clean() {
-      echo "Cleaning up temporary store at '$storePath'..."
-
-      rm -rf "$storePath"
-    }
-
-    echo "Copying pnpm store '${pnpmDeps}' to temporary store..."
-
-    if [[ $fetcherVersion -ge 3 ]]; then
-      tar --zstd -xf "${pnpmDeps}/pnpm-store.tar.zst" -C "$storePath"
-    else
-      cp -Tr "${pnpmDeps}" "$storePath"
-    fi
-
-    chmod -R +w "$storePath"
-
-    echo "Run 'pnpm install --store-dir \"$storePath\"' to install packages from this store."
-
-    trap clean EXIT
-
-    pnpm server start \
-      --store-dir "$storePath"
-  '';
-}
diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 626849d7b680..e200d8debcd4 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   writeScript,
-  callPackages,
+  fetchPnpmDeps,
   fetchurl,
   installShellFiles,
   nodejs,
@@ -11,6 +11,7 @@
   version,
   hash,
   buildPackages,
+  pnpmConfigHook,
 }:
 let
   majorVersion = lib.versions.major version;
@@ -71,12 +72,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru =
     let
-      fetchDepsAttrs = callPackages ./fetch-deps {
-        pnpm = buildPackages."pnpm_${lib.versions.major version}";
-      };
+      pnpm' = buildPackages."pnpm_${lib.versions.major version}";
     in
     {
-      inherit (fetchDepsAttrs) fetchDeps configHook;
+      fetchDeps =
+        { ... }@args:
+        fetchPnpmDeps args
+        // {
+          pnpm = pnpm';
+        };
+      configHook = pnpmConfigHook.overrideAttrs (prevAttrs: {
+        propagatedBuildInputs = prevAttrs.propagatedBuildInputs or [ ] ++ [
+          pnpm'
+        ];
+      });
       inherit majorVersion;
 
       tests.version = lib.optionalAttrs withNode (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d751f8a13b1..e651b36d1f30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3606,6 +3606,11 @@ with pkgs;
     ;
   pnpm = pnpm_10;
 
+  inherit (callPackages ../build-support/node/fetch-pnpm-deps { })
+    fetchPnpmDeps
+    pnpmConfigHook
+    ;
+
   po4a = perlPackages.Po4a;
 
   podman-compose = python3Packages.callPackage ../applications/virtualization/podman-compose { };
