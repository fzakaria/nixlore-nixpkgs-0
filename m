From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPnpmDeps: deprecate fetcherVersion = 1, schedule removal for 26.11
Date: Fri, 24 Apr 2026 22:52:01 +0000
Message-ID: <513215.patch.6b6d15b8208b@nixpkgs.nixlore.dev>
In-Reply-To: <513215@nixpkgs.nixlore.dev>
References: <513215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513215/commits/6b6d15b8208b68aa358277bc85d3dc1333a6334b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetcherVersion = 1 was kept around for backwards compatibility while
callers migrated to 2/3.

Emit a `lib.warnIf` warning pointing at the affected pname whenever v1
is used.

After 26.11 ships, a follow-up PR should drop 1 from
`supportedFetcherVersions` and clean up the dead v1 code paths in
default.nix, pnpm-config-hook.sh and serve.nix.

Also rewrite the manual section to recommend fetcherVersion = 3 for new
packages and mark v1 as deprecated/scheduled-for-removal in the
version history.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../javascript.section.md                     |  23 +-
 doc/release-notes/rl-2605.section.md          |   6 +
 .../node/fetch-pnpm-deps/default.nix          | 262 +++++++++---------
 3 files changed, 145 insertions(+), 146 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index abacb7e2f9c8..362130e5ba5f 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -483,40 +483,29 @@ In this example, `prePnpmInstall` will be run by both `pnpmConfigHook` and by th
 
 #### pnpm `fetcherVersion` {#javascript-pnpm-fetcherVersion}
 
-This is the version of the output of `fetchPnpmDeps`, if you haven't set it already, you can use `1` with your current hash:
+This is the version of the output of `fetchPnpmDeps`. New packages should use `3`:
 
 ```nix
 {
   # ...
   pnpmDeps = fetchPnpmDeps {
     # ...
-    fetcherVersion = 1;
-    hash = "..."; # you can use your already set hash here
-  };
-}
-```
-
-After upgrading to a newer `fetcherVersion`, you need to regenerate the hash:
-
-```nix
-{
-  # ...
-  pnpmDeps = fetchPnpmDeps {
-    # ...
-    fetcherVersion = 2;
+    fetcherVersion = 3;
     hash = "..."; # clear this hash and generate a new one
   };
 }
 ```
 
+When upgrading to a newer `fetcherVersion`, you need to regenerate the hash.
+
 This variable ensures that we can make changes to the output of `fetchPnpmDeps` without breaking existing hashes.
 Changes can include workarounds or bug fixes to existing PNPM issues.
 
 ##### Version history {#javascript-pnpm-fetcherVersion-versionHistory}
 
-- 1: Initial version, nothing special
+- 1: Initial version, nothing special. **Deprecated: Scheduled for removal in the 26.11 release.**. New packages must not use this value.
 - 2: [Ensure consistent permissions](https://github.com/NixOS/nixpkgs/pull/422975)
-- 3: [Build a reproducible tarball](https://github.com/NixOS/nixpkgs/pull/469950)
+- 3: [Build a reproducible tarball](https://github.com/NixOS/nixpkgs/pull/469950). **Recommended**
 
 ### Yarn {#javascript-yarn}
 
diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index b133b37cd5c7..40f605b2315d 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -298,6 +298,12 @@
 
 - `fetchPnpmDeps` and `pnpmConfigHook` were added as top-level attributes, replacing the now deprecated `pnpm.fetchDeps` and `pnpm.configHook` attributes.
 
+- `fetchPnpmDeps`' `fetcherVersion = 1` is deprecated and scheduled for removal
+  in the 26.11 release. A deprecation warning has been added. Packages still on
+  `fetcherVersion = 1` should migrate to `fetcherVersion = 3` and regenerate
+  their hashes. See the [pnpm `fetcherVersion`
+  section](#javascript-pnpm-fetcherVersion) of the manual for details.
+
 - `buildNpmPackage` now supports `npmDepsFetcherVersion` (and `fetchNpmDeps` now supports `fetcherVersion`). Set to `2` to enable packument caching, which fixes builds for projects using npm workspaces.
 
 - Added `dell-bios-fan-control` package and service.
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 529370d302d9..582ea2715011 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -61,139 +61,143 @@ in
       "fetchPnpmDeps `fetcherVersion` is not set to a supported value (${lib.concatStringsSep ", " (map toString supportedFetcherVersions)}), see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
     ) true;
 
-    stdenvNoCC.mkDerivation (
-      finalAttrs:
+    lib.warnIf (fetcherVersion == 1)
+      "fetchPnpmDeps: `fetcherVersion = 1` is deprecated and scheduled for removal in the 26.11 release. Please migrate `${pname}` to `fetcherVersion = 3` and regenerate the hash. See https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
+
+      stdenvNoCC.mkDerivation
       (
-        args'
-        // {
-          name = "${pname}-pnpm-deps";
-
-          nativeBuildInputs = [
-            cacert
-            jq
-            moreutils
-            pnpm # from args
-            yq
-            zstd
-          ]
-          ++ args.nativeBuildInputs or [ ];
-
-          impureEnvVars =
-            lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ] ++ args.impureEnvVars or [ ];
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
-            # Store newer fetcherVersion in case pnpmConfigHook also needs it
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
-            # This folder contains symlinks to /build/source which we don't need
-            # since https://github.com/pnpm/pnpm/releases/tag/v10.27.0
-            rm -rf $storePath/{v3,v10}/projects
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
-          passthru = args.passthru or { } // {
-            inherit fetcherVersion;
-            serve = callPackage ./serve.nix {
-              inherit pnpm; # from args
-              pnpmDeps = finalAttrs.finalPackage;
+        finalAttrs:
+        (
+          args'
+          // {
+            name = "${pname}-pnpm-deps";
+
+            nativeBuildInputs = [
+              cacert
+              jq
+              moreutils
+              pnpm # from args
+              yq
+              zstd
+            ]
+            ++ args.nativeBuildInputs or [ ];
+
+            impureEnvVars =
+              lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ] ++ args.impureEnvVars or [ ];
+
+            installPhase = ''
+              runHook preInstall
+
+              lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
+              if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
+                echo "ERROR: lockfileVersion $lockfileVersion in pnpm-lock.yaml is too new for the provided pnpm version ${lib.versions.major pnpm.version}!"
+                exit 1
+              fi
+
+              export HOME=$(mktemp -d)
+
+              # For fetcherVersion < 3, the pnpm store files are placed directly into $out.
+              # For fetcherVersion >= 3, it is bundled into a compressed tarball within $out,
+              # without distributing the uncompressed store files.
+              if [[ ${toString fetcherVersion} -ge 3 ]]; then
+                mkdir $out
+                storePath=$(mktemp -d)
+              else
+                storePath=$out
+              fi
+
+              # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
+              # any pnpm command would fail in that directory, the following disables this
+              pushd ..
+              pnpm config set manage-package-manager-versions false
+              popd
+
+              pnpm config set store-dir $storePath
+              # Some packages produce platform dependent outputs. We do not want to cache those in the global store
+              pnpm config set side-effects-cache false
+              # As we pin pnpm versions, we don't really care about updates
+              pnpm config set update-notifier false
+              # Run any additional pnpm configuration commands that users provide.
+              ${prePnpmInstall}
+              # pnpm is going to warn us about using --force
+              # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
+              pnpm install \
+                  --force \
+                  --ignore-scripts \
+                  ${lib.escapeShellArgs filterFlags} \
+                  ${lib.escapeShellArgs pnpmInstallFlags} \
+                  --registry="$NIX_NPM_REGISTRY" \
+                  --frozen-lockfile
+
+              # Store newer fetcherVersion in case pnpmConfigHook also needs it
+              if [[ ${toString fetcherVersion} -gt 1 ]]; then
+                echo ${toString fetcherVersion} > $out/.fetcher-version
+              fi
+
+              runHook postInstall
+            '';
+
+            fixupPhase = ''
+              runHook preFixup
+
+              # Remove timestamp and sort the json files
+              rm -rf $storePath/{v3,v10}/tmp
+              for f in $(find $storePath -name "*.json"); do
+                jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
+              done
+
+              # This folder contains symlinks to /build/source which we don't need
+              # since https://github.com/pnpm/pnpm/releases/tag/v10.27.0
+              rm -rf $storePath/{v3,v10}/projects
+
+              # Ensure consistent permissions
+              # NOTE: For reasons not yet fully understood, pnpm might create files with
+              # inconsistent permissions, for example inside the ubuntu-24.04
+              # github actions runner.
+              # To ensure stable derivations, we need to set permissions
+              # consistently, namely:
+              # * All files with `-exec` suffix have 555.
+              # * All other files have 444.
+              # * All folders have 555.
+              # See https://github.com/NixOS/nixpkgs/pull/350063
+              # See https://github.com/NixOS/nixpkgs/issues/422889
+              if [[ ${toString fetcherVersion} -ge 2 ]]; then
+                find $storePath -type f -name "*-exec" -print0 | xargs -0 chmod 555
+                find $storePath -type f -not -name "*-exec" -print0 | xargs -0 chmod 444
+                find $storePath -type d -print0 | xargs -0 chmod 555
+              fi
+
+              if [[ ${toString fetcherVersion} -ge 3 ]]; then
+                (
+                  cd $storePath
+
+                  # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
+                  tar --sort=name \
+                    --mtime="@$SOURCE_DATE_EPOCH" \
+                    --owner=0 --group=0 --numeric-owner \
+                    --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
+                    --zstd -cf $out/pnpm-store.tar.zst .
+                )
+              fi
+
+              runHook postFixup
+            '';
+
+            passthru = args.passthru or { } // {
+              inherit fetcherVersion;
+              serve = callPackage ./serve.nix {
+                inherit pnpm; # from args
+                pnpmDeps = finalAttrs.finalPackage;
+              };
             };
-          };
 
-          dontConfigure = true;
-          dontBuild = true;
-          outputHashMode = "recursive";
-        }
-        // hash'
+            dontConfigure = true;
+            dontBuild = true;
+            outputHashMode = "recursive";
+          }
+          // hash'
+        )
       )
-    )
   );
 
   pnpmConfigHook = makeSetupHook {
