From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: init at 0.2.0-rc.2
Date: Wed, 07 Oct 2026 08:12:38 +0000
Message-ID: <571214.patch.50e07b2bb66c@nixpkgs.nixlore.dev>
In-Reply-To: <571214@nixpkgs.nixlore.dev>
References: <571214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571214/commits/50e07b2bb66c27ae75b0018265060df54f111246
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../expose-internals-profile-resolution.patch |  50 ++++++
 pkgs/by-name/de/deepseek-harness/package.nix  | 162 ++++++++++++++++++
 2 files changed, 212 insertions(+)
 create mode 100644 pkgs/by-name/de/deepseek-harness/expose-internals-profile-resolution.patch
 create mode 100644 pkgs/by-name/de/deepseek-harness/package.nix

diff --git a/pkgs/by-name/de/deepseek-harness/expose-internals-profile-resolution.patch b/pkgs/by-name/de/deepseek-harness/expose-internals-profile-resolution.patch
new file mode 100644
index 000000000000..0104c3b3ec6c
--- /dev/null
+++ b/pkgs/by-name/de/deepseek-harness/expose-internals-profile-resolution.patch
@@ -0,0 +1,50 @@
+--- a/packages/boot/app-boot/src/profile-resolution/resolver.ts
++++ b/packages/boot/app-boot/src/profile-resolution/resolver.ts
+@@ -517,20 +517,39 @@
+   }
+ }
+
++// Prefer a plain internal require when the launcher passes
++// --expose-internals, falling back to the native addon otherwise.
++// node-addon-require-builtin's binary scan does not recognize
++// toolchain-built Node (e.g. nixpkgs) and fails every profile boot with
++// Unsupported/no-getter. The dsh wrapper always passes the flag.
++// Mirrors vendor/loader's requireInternal. Drop once upstream branches on
++// execArgv here.
++function requireInternalOrAddon(
++  load: (moduleId: string) => unknown,
++  moduleId: string,
++): unknown {
++  if (process.execArgv.includes('--expose-internals')) {
++    try {
++      return load(moduleId)
++    } catch {}
++  }
++  const addon = load('node-addon-require-builtin') as { requireBuiltin(moduleId: string): unknown }
++  return addon.requireBuiltin(moduleId)
++}
++
+ function internalModules(): InternalModules {
+   const require = createRequire(import.meta.url)
+-  const addon = require('node-addon-require-builtin') as { requireBuiltin(moduleId: string): unknown }
+-  const esmModule = addon.requireBuiltin('internal/modules/esm/loader') as {
++  const esmModule = requireInternalOrAddon(require, 'internal/modules/esm/loader') as {
+     getOrInitializeCascadedLoader(): ModuleLoaderV1 | ModuleLoaderV2
+   }
+-  const cjsModule = addon.requireBuiltin('internal/modules/cjs/loader') as { Module: CommonJsModule }
+-  const cjsHelpers = addon.requireBuiltin('internal/modules/helpers') as {
++  const cjsModule = requireInternalOrAddon(require, 'internal/modules/cjs/loader') as { Module: CommonJsModule }
++  const cjsHelpers = requireInternalOrAddon(require, 'internal/modules/helpers') as {
+     getCjsConditions(): ReadonlySet<string>
+   }
+-  const esmUtils = addon.requireBuiltin('internal/modules/esm/utils') as {
++  const esmUtils = requireInternalOrAddon(require, 'internal/modules/esm/utils') as {
+     getDefaultConditions(): readonly string[]
+   }
+-  const esmResolve = addon.requireBuiltin('internal/modules/esm/resolve') as {
++  const esmResolve = requireInternalOrAddon(require, 'internal/modules/esm/resolve') as {
+     defaultResolve(
+       specifier: string,
+       context: { parentURL?: string; conditions?: readonly string[] },
+     ): ResolveResult
+   }
diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
new file mode 100644
index 000000000000..1f4c3055ac97
--- /dev/null
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  stdenv,
+  curl,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeBinaryWrapper,
+  nodejs_24,
+  pnpm_11,
+  pnpmBuildHook,
+  pnpmConfigHook,
+  runCommand,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deepseek-harness";
+  version = "0.2.0-rc.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "deepseek-ai";
+    repo = "deepseek-harness";
+    tag = "dsh-v${finalAttrs.version}";
+    hash = "sha256-8r1HngwiAK6cjH5f70tBXsIx1wce2f3wp3VeYvq6/o0=";
+
+    # Capture the commit hash at fetch time to avoid git build dependency
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+      git rev-parse HEAD > .git-commit
+      rm -rf .git
+    '';
+  };
+
+  # internalModules() calls node-addon-require-builtin unconditionally, but
+  # its binary scan does not recognize toolchain-built Node
+  # (Unsupported/no-getter), breaking every `dsh --profile …` boot. Prefer a
+  # plain require under --expose-internals (which the wrapper below passes).
+  patches = [
+    ./expose-internals-profile-resolution.patch
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-+7jFaROKpN8XHFpulloK2lb0GsYXbEdMs/V7ZO9leKE=";
+  };
+
+  nativeBuildInputs = [
+    nodejs_24
+    pnpmConfigHook
+    pnpmBuildHook
+    pnpm_11
+    makeBinaryWrapper
+  ];
+
+  preBuild = ''
+    export DSH_CLIENT_COMMIT_HASH=$(cat $src/.git-commit)
+    export DSH_CLIENT_BUILD_PROFILE="official";
+  '';
+
+  # The root 'build' script runs both 'build:lib' and 'build:web'
+  # pnpmBuildHook runs 'pnpm run build' by default
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec/dsh
+    cp -r . $out/libexec/dsh/
+
+    # The .git-commit marker only feeds the build-time commit stamp.
+    rm -f $out/libexec/dsh/.git-commit
+
+    # Drop dangling symlinks from optional cross-platform packages.
+    find $out/libexec/dsh/node_modules/.pnpm -type l ! -exec test -e {} \; -delete
+
+    # Mirror workspace packages to the root node_modules so the loader's bare import() resolves.
+    shopt -s nullglob
+    store_scopes=("$out/libexec/dsh/node_modules/.pnpm/node_modules/"@*/)
+    for scope in "''${store_scopes[@]}"; do
+      scope_name=$(basename "$scope")
+      mkdir -p "$out/libexec/dsh/node_modules/$scope_name"
+      for pkg in "$scope"*; do
+        # -n: do not dereference an existing symlink-to-dir
+        ln -sfn "../.pnpm/node_modules/$scope_name/$(basename "$pkg")" \
+          "$out/libexec/dsh/node_modules/$scope_name/$(basename "$pkg")"
+      done
+    done
+
+    # --expose-internals is required by the HMR service and the loader's internal module loader
+    makeBinaryWrapper ${nodejs_24}/bin/node $out/bin/dsh \
+      --prefix PATH : ${lib.makeBinPath [ pnpm_11 ]} \
+      --add-flags "--expose-internals $out/libexec/dsh/apps/cli/lib/bin.js"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    export HOME=$TMPDIR
+    $out/bin/dsh --version
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      # TODO: Drop after 1.0
+      extraArgs = [
+        "--version"
+        "unstable"
+      ];
+    };
+    tests = {
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+      web-boot =
+        runCommand "deepseek-harness-web-boot"
+          {
+            nativeBuildInputs = [
+              curl
+              finalAttrs.finalPackage
+            ];
+          }
+          ''
+            export HOME=$TMPDIR
+            dsh --profile web --no-open >server.log 2>&1 &
+            pid=$!
+            trap 'kill $pid 2>/dev/null || true' EXIT
+            for i in $(seq 1 30); do
+              if launch_url=$(grep -o 'http://127.0.0.1:3080/?token=[^[:space:]]*' server.log); then
+                break
+              fi
+              sleep 1
+            done
+            curl --fail --silent "''${launch_url:-}" | grep -q '<!doctype html>'
+            touch $out
+          '';
+    };
+  };
+
+  meta = {
+    description = "AI agent harness with a plugin-based architecture";
+    longDescription = ''
+      DeepSeek Harness (dsh) is a self-hosted AI agent harness built around a
+      plugin architecture — "Everything is a Plugin". It ships a CLI and a web
+      UI and is extended through workspace plugins.
+    '';
+    homepage = "https://github.com/deepseek-ai/deepseek-harness";
+    license = lib.licenses.mit;
+    mainProgram = "dsh";
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [
+      Dietr1ch
+      tlvince
+    ];
+  };
+})
