From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nodejs, buildNpmPackage: pass npm flags to Git dependency preparation
Date: Sat, 01 Aug 2026 01:36:08 +0000
Message-ID: <547948.patch.3919df991f57@nixpkgs.nixlore.dev>
In-Reply-To: <547948@nixpkgs.nixlore.dev>
References: <547948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547948/commits/3919df991f5715005db842afe029e1418ae81247
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nested npm process that prepares Git dependencies got its flags by
word splitting `$npmFlags` and friends from its environment. That never
included the `npm*FlagsArray` variables, and with
`__structuredAttrs = true` it included nothing.

npmConfigHook now exports the flag lists `@Q`-quoted in NIX_NPM_FLAGS,
NIX_NPM_INSTALL_FLAGS and NIX_NPM_REBUILD_FLAGS, and the patch `eval`s
them back into arrays.

code-server and openvscode-server set NIX_NODEJS_BUILDNPMPACKAGE without
npmConfigHook, so the new variables are unset and their nested npm gets
no flags. Neither sets any.
---
 .../node/build-npm-package/hooks/npm-config-hook.sh        | 5 +++++
 .../web/nodejs/node-npm-build-npm-package-logic.patch      | 7 +++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index b2534cf1bacd..58f69dac5f2b 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -19,6 +19,11 @@ npmConfigHook() {
     concatTo nixNpmInstallFlags npmInstallFlags npmInstallFlagsArray
     concatTo nixNpmRebuildFlags npmRebuildFlags npmRebuildFlagsArray
 
+    # For the nested npm, which `eval`s these back into arrays.
+    export NIX_NPM_FLAGS="${nixNpmFlags[*]@Q}"
+    export NIX_NPM_INSTALL_FLAGS="${nixNpmInstallFlags[*]@Q}"
+    export NIX_NPM_REBUILD_FLAGS="${nixNpmRebuildFlags[*]@Q}"
+
     if [ -n "${npmRoot-}" ]; then
       pushd "$npmRoot"
     fi
diff --git a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch b/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
index a24ab07a3d80..dc67e707392b 100644
--- a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
+++ b/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
@@ -7,6 +7,8 @@ This introduces fixes for 4 issues:
 3. We get useless warnings that clog up logs when using a v1 lockfile, so we silence them.
 4. npm looks at a hidden lockfile to determine if files have binaries to link into `node_modules/.bin`. When using a v1 lockfile offline, this lockfile does not contain enough info, leading to binaries for packages such as Webpack not being available to scripts. We used to work around this by making npm ignore the hidden lockfile by creating a file, but now we just disable the code path entirely.
 
+Fix 2 reads npm flags from NIX_NPM_FLAGS, NIX_NPM_INSTALL_FLAGS and NIX_NPM_REBUILD_FLAGS, which npmHooks.npmConfigHook sets. Keep the patch and the hook in sync.
+
 To update:
 1. Run `git diff` from an npm checkout
 2. Run `fix-npm-patch-paths.sh`
@@ -42,14 +44,15 @@ diff --git a/deps/npm/node_modules/pacote/lib/git.js b/deps/npm/node_modules/pac
 index 1fa8b1f96..a026bb50d 100644
 --- a/deps/npm/node_modules/pacote/lib/git.js
 +++ b/deps/npm/node_modules/pacote/lib/git.js
-@@ -188,6 +188,24 @@ class GitFetcher extends Fetcher {
+@@ -188,6 +188,25 @@ class GitFetcher extends Fetcher {
        }
        noPrepare.push(this.resolved)
  
 +      if (process.env['NIX_NODEJS_BUILDNPMPACKAGE']) {
 +        const spawn = require('@npmcli/promise-spawn')
 +
-+        const npmWithNixFlags = (args, cmd) => spawn('bash', ['-c', 'npm ' + args + ` $npm${cmd}Flags "$\{npm${cmd}FlagsArray[@]}" $npmFlags "$\{npmFlagsArray[@]}" || [ -n "$forceGitDeps" ]`], { cwd: dir, env: { ...process.env, _PACOTE_NO_PREPARE_: noPrepare.join('\n') } }, { message: `\`npm ${args}\` failed` })
++        // NIX_NPM_*FLAGS are `@Q`-quoted lists set by npmConfigHook.
++        const npmWithNixFlags = (args, cmd) => spawn('bash', ['-c', `eval "flags=($\{NIX_NPM_${cmd.toUpperCase()}_FLAGS} $\{NIX_NPM_FLAGS})"; npm ${args} "$\{flags[@]}" || [ -n "$forceGitDeps" ]`], { cwd: dir, env: { ...process.env, _PACOTE_NO_PREPARE_: noPrepare.join('\n') } }, { message: `\`npm ${args}\` failed` })
 +        const patchShebangs = () => spawn('bash', ['-c', 'source $stdenv/setup; patchShebangs node_modules'], { cwd: dir })
 +
 +        // the DirFetcher will do its own preparation to run the prepare scripts
