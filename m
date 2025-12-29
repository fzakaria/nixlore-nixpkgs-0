From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] bun: init configHook and fetchDeps; bun: switch to finalAttrs from rec
Date: Mon, 29 Dec 2025 05:08:16 +0000
Message-ID: <474966.patch.980ea67f29df@nixpkgs.nixlore.dev>
In-Reply-To: <474966@nixpkgs.nixlore.dev>
References: <474966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474966/commits/980ea67f29dfac29463c03d7496f8a498564887b
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bun: switch to finalAttrs from rec

Could speed up hydra?

bun: added hook tests and improve passthru for hooks

Co-authored-by: Winter <winter@winter.cafe>

fixup: bun: cleaned up bun hook; bun: fix arguments; bun: remove
lockfile version specifier; bun: moved fetch-dir hooks to hooks dir;
bun: fix test to include unzip in nativebuildinputs for benDeps

Lockfile version is lock unless for bugfixes read here for context:
https://github.com/oven-sh/bun/issues/7295#issuecomment-2613695984

bun: add build test subdir to bundeps

Apply suggestions from code review

Co-authored-by: Seth Flynn <getchoo@tuta.io>
---
 .../javascript.section.md                     | 136 ++++++++++++++++++
 doc/redirects.json                            |  12 ++
 pkgs/by-name/bu/bun/hooks/bun-config-hook.sh  |  56 ++++++++
 pkgs/by-name/bu/bun/hooks/default.nix         |  93 ++++++++++++
 pkgs/by-name/bu/bun/package.nix               |  27 ++--
 5 files changed, 313 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
 create mode 100644 pkgs/by-name/bu/bun/hooks/default.nix

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 3af4d1d86099..1f9c506a26a8 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -540,6 +540,142 @@ Changes can include workarounds or bug fixes to existing PNPM issues.
 - 2: [Ensure consistent permissions](https://github.com/NixOS/nixpkgs/pull/422975)
 - 3: [Build a reproducible tarball](https://github.com/NixOS/nixpkgs/pull/469950)
 
+### Bun {#javascript-bun}
+
+Bun based projects use a `bun.lock` file instead of a `package-lock.json` to pin dependencies. Nixpkgs provides a hooks below to for install dependacies via `bun.configHook` which configures the project to install via the use of `bunDeps` before building the project.
+
+```nix
+{
+  stdenv,
+  bun,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "foo";
+  version = "0-unstable-1980-01-01";
+
+  src = {
+    # ...
+  };
+
+  nativeBuildInputs = [
+    bun.configHook
+  ];
+
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "..."; # clear this and generate a new one
+  };
+})
+```
+
+`bun.configHook` supports additional flags to `bun install` via `bunInstallFlags`
+
+```nix
+{
+  stdenv,
+  bun,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "foo";
+  version = "0-unstable-1980-01-01";
+
+  src = {
+    # ...
+  };
+
+  bunInstallFlags = [ "--shamefully-hoist" ];
+
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs) bunInstallFlags;
+  };
+})
+```
+
+
+#### Dealing with `sourceRoot` {#javascript-bun-sourceRoot}
+
+If the bun project is in a subdirectory, you can just define `sourceRoot` or `setSourceRoot` for `fetchDeps`.
+If `sourceRoot` is different between the parent derivation and `fetchDeps`, you will have to set `bunRoot` to effectively be the same location as it is in `fetchDeps`.
+
+Assuming the following directory structure, we can define `sourceRoot` and `bunRoot` as follows:
+
+```
+.
+├── frontend
+│   ├── ...
+│   ├── package.json
+│   └── bun.lock
+└── ...
+```
+
+```nix
+{
+  #...
+  bunDeps = bun.fetchDeps {
+    #...
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+  };
+
+  # by default the working directory is the extracted source
+  bunRoot = "frontend";
+}
+```
+
+#### Bun workspaces {#javascript-bun-workspaces}
+
+If you need to use a Bun workspace for your project, then set `bunWorkspaces = [ "<workspace project name 1>" "<workspace project name 2>" ]`, etc, in your `bun.fetchDeps` call,
+which will make Bun only install dependencies for those workspace packages.
+
+For example:
+
+```nix
+{
+  #...
+  bunWorkspaces = [ "@astrojs/language-server" ];
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs) bunWorkspaces;
+    #...
+  };
+}
+```
+
+The above would make `bun.fetchDeps` call only install dependencies for the `@astrojs/language-server` workspace package.
+Note that you do not need to set `sourceRoot` to make this work.
+
+Usually in such cases, you'd want to use `bun --filter=<bun workspace name> build` to build your project, as `npmHooks.npmBuildHook` probably won't work. A `buildPhase` based on the following example will probably fit most workspace projects:
+
+```nix
+{
+  buildPhase = ''
+    runHook preBuild
+
+    bun --filter=@astrojs/language-server build
+
+    runHook postBuild
+  '';
+}
+```
+
+#### Additional Bun Commands and settings {#javascript-bun-extraCommands}
+
+If you require setting an additional Bun configuration setting (such as `--dry-run` or similar),
+set `preBunInstall` to the right commands to run. For example:
+
+```nix
+{
+  preBunInstall = ''
+    --dry-run
+  '';
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs) preBunInstall;
+    #...
+  };
+}
+```
+
+In this example, `preBunInstall` will be run by both `bun.configHook` and by the `bun.fetchDeps` builder.
+
 ### Yarn {#javascript-yarn}
 
 Yarn based projects use a `yarn.lock` file instead of a `package-lock.json` to pin dependencies.
diff --git a/doc/redirects.json b/doc/redirects.json
index 879145eed084..e49e211f173b 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3488,6 +3488,18 @@
   "javascript-pnpm-fetcherVersion-versionHistory": [
     "index.html#javascript-pnpm-fetcherVersion-versionHistory"
   ],
+  "javascript-bun": [
+    "index.html#javascript-bun"
+  ],
+  "javascript-bun-sourceRoot": [
+    "index.html#javascript-bun-sourceRoot"
+  ],
+  "javascript-bun-workspaces": [
+    "index.html#javascript-bun-workspaces"
+  ],
+  "javascript-bun-extraCommands": [
+    "index.html#javascript-bun-extraCommands"
+  ],
   "javascript-yarn": [
     "index.html#javascript-yarn"
   ],
diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
new file mode 100644
index 000000000000..21320fe65b80
--- /dev/null
+++ b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
@@ -0,0 +1,56 @@
+# shellcheck shell=bash
+# shellcheck disable=SC2164
+
+bunConfigHook() {
+    echo "Executing bunConfigHook"
+
+    if [ -n "${bunRoot-}" ]; then
+      pushd "$bunRoot"
+    fi
+
+    if [ -z "${bunDeps-}" ]; then
+      echo "Error: 'bunDeps' must be set when using bunConfigHook."
+      exit 1
+    fi
+
+    # `bunDeps` should be a tarball
+    unpackFile "$bunDeps"
+    bunDepsCopy="$(stripHash "./nix" | xargs realpath)"
+
+    echo "Configuring bun store"
+
+    HOME=$(mktemp -d)
+    BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+    export HOME BUN_INSTALL_CACHE_DIR
+
+    cp -Tr "$bunDepsCopy" "$BUN_INSTALL_CACHE_DIR"
+    chmod -R +w "$BUN_INSTALL_CACHE_DIR"
+
+    echo "Installing dependencies"
+    if [[ -n "$bunWorkspaces" ]]; then
+        local IFS=" "
+        for ws in $bunWorkspaces; do
+            bunInstallFlags+=("--filter=$ws")
+        done
+    fi
+
+    runHook preBunInstall
+
+    bun install \
+        --registry=http://localhost \
+        --ignore-scripts \
+        "${bunInstallFlags[@]}" \
+        --frozen-lockfile
+
+    echo "Patching scripts"
+
+    patchShebangs node_modules/{*,.*}
+
+    if [ -n "${bunRoot-}" ]; then
+      popd
+    fi
+
+    echo "Finished bunConfigHook"
+}
+
+postConfigureHooks+=(bunConfigHook)
diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
new file mode 100644
index 000000000000..608aad78655f
--- /dev/null
+++ b/pkgs/by-name/bu/bun/hooks/default.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenvNoCC,
+  jq,
+  moreutils,
+  cacert,
+  makeSetupHook,
+  bun,
+}:
+
+{
+  fetchDeps = lib.makeOverridable (
+    lib.fetchers.withNormalizedHash { } (
+      {
+        name ?
+          lib.optionalString (args ? "pname" && args ? "version") "${args.pname}-${args.version}-"
+          + "bun-deps.tar.gz",
+        workspaces ? [ ],
+        preInstall ? "",
+        installFlags ? [ ],
+        outputHash,
+        outputHashAlgo,
+        ...
+      }@args:
+      let
+        args' = builtins.removeAttrs args [
+          "pname"
+          "version"
+          "workspaces"
+          "preInstall"
+          "installFlags"
+        ];
+      in
+      stdenvNoCC.mkDerivation (
+        args'
+        // {
+          inherit name;
+
+          nativeBuildInputs = [
+            cacert
+            jq
+            moreutils
+            bun
+          ]
+          ++ args'.nativeBuildInputs or [ ];
+
+          installPhase =
+            args.installPhase or ''
+              runHook preInstall
+
+              export HOME=$(mktemp -d)
+              export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+
+              ${preInstall}
+
+              bun install \
+                  --force \
+                  ${lib.escapeShellArgs (lib.map (package: "--filter=${package}") workspaces)} \
+                  ${lib.escapeShellArgs installFlags} \
+                  --frozen-lockfile
+
+              runHook postInstall
+            '';
+
+          # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
+          fixupPhase =
+            args.fixupPhase or ''
+              runHook preFixup
+
+              tar --sort=name \
+                --mtime="@$SOURCE_DATE_EPOCH" \
+                --owner=0 --group=0 --numeric-owner \
+                --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
+                -czf $out $BUN_INSTALL_CACHE_DIR
+
+                runHook postFixup
+            '';
+
+          dontConfigure = args'.dontConfigure or true;
+          dontBuild = args'.dontBuild or true;
+
+          inherit outputHash outputHashAlgo;
+          outputHashMode = "recursive";
+        }
+      )
+    )
+  );
+
+  configHook = makeSetupHook {
+    name = "bun-config-hook";
+    propagatedBuildInputs = [ bun ];
+  } ./bun-config-hook.sh;
+}
diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 9c4b3b9ff9bc..4b05990a28ee 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -14,14 +14,16 @@
   cctools,
   darwin,
   rcodesign,
+  callPackage,
+  callPackages,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   version = "1.3.5";
   pname = "bun";
 
   src =
-    passthru.sources.${stdenvNoCC.hostPlatform.system}
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 
   sourceRoot =
@@ -86,19 +88,19 @@ stdenvNoCC.mkDerivation rec {
   passthru = {
     sources = {
       "aarch64-darwin" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-darwin-aarch64.zip";
         hash = "sha256-2xdYikrqiASFaCXUvq0/BeHzcnbKYG8342m09y810/s=";
       };
       "aarch64-linux" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64.zip";
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-aarch64.zip";
         hash = "sha256-7QEAD4W9l3hSKK0oRdySoYYLgFSFaCbXMXaQrI+O50s=";
       };
       "x86_64-darwin" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-x64-baseline.zip";
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-darwin-x64-baseline.zip";
         hash = "sha256-NLmla4UQWNr6G8nWEjPyw4OqmWiJu6MLMYD1zMLP8bI=";
       };
       "x86_64-linux" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64.zip";
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-x64.zip";
         hash = "sha256-cFHYapJK7+o+C5YhO1/Y95wHk/nK5lNCM+Yn5cPbRmk=";
       };
     };
@@ -112,18 +114,20 @@ stdenvNoCC.mkDerivation rec {
         ]
       }"
       NEW_VERSION=$(curl --silent https://api.github.com/repos/oven-sh/bun/releases/latest | jq '.tag_name | ltrimstr("bun-v")' --raw-output)
-      if [[ "${version}" = "$NEW_VERSION" ]]; then
+      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
           echo "The new version same as the old version."
           exit 0
       fi
-      for platform in ${lib.escapeShellArgs meta.platforms}; do
+      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
         update-source-version "bun" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
       done
     '';
+
+    inherit (callPackages ./hooks { bun = finalAttrs.finalPackage; }) fetchDeps configHook;
   };
   meta = {
     homepage = "https://bun.sh";
-    changelog = "https://bun.sh/blog/bun-v${version}";
+    changelog = "https://bun.sh/blog/bun-v${finalAttrs.version}";
     description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     longDescription = ''
@@ -141,8 +145,9 @@ stdenvNoCC.mkDerivation rec {
       cdmistman
       coffeeispower
       diogomdp
+      eveeifyeve
     ];
-    platforms = builtins.attrNames passthru.sources;
+    platforms = builtins.attrNames finalAttrs.passthru.sources;
     # Broken for Musl at 2024-01-13, tracking issue:
     # https://github.com/NixOS/nixpkgs/issues/280716
     broken = stdenvNoCC.hostPlatform.isMusl;
@@ -150,4 +155,4 @@ stdenvNoCC.mkDerivation rec {
     # Hangs when run via Rosetta 2 on Apple Silicon
     hydraPlatforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
   };
-}
+})
