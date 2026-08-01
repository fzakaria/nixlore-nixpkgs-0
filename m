From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nodejs, buildNpmPackage, importNpmLock: fix Git dependencies and npm flags with structured attributes
Date: Sat, 01 Aug 2026 01:36:04 +0000
Message-ID: <547948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547948
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

With `__structuredAttrs = true` (#205690):

1. A Git dependency that npm has to prepare (for example, one with a build or install script) fails in `npmConfigHook`:
   ```
   npm error command bash -c source $stdenv/setup; patchShebangs node_modules
   npm error bash: line 1: /setup: No such file or directory
   npm error bash: line 1: patchShebangs: command not found
   ```
   Found while packaging `eez-studio` (#493671), which is currently blocked on this.

2. Only the first element of `npmFlags`, `npmInstallFlags`, `npmRebuildFlags`, `npmBuildFlags`, `npmPackFlags` and `npmPruneFlags` reaches npm, and none reach the nested npm that prepares Git dependencies.

   importNpmLock's `npmConfigHook` has the same bug. Even callers that never opted in are affected there, because `importNpmLock.buildNodeModules` enables structured attributes by default.

## Cause

With structured attributes, derivation attributes are shell variables instead of environment variables and lists are Bash arrays.

1. `node-npm-build-npm-package-logic.patch` makes npm prepare Git dependencies with shell commands, one of which runs a nested npm. Those commands read `stdenv`, `forceGitDeps` and the npm flags from the environment, but structured attributes don't export them.
2. The hooks expand `$npmFlags`, which for an array is its first element.

## Fix

1. `npmConfigHook` exports `stdenv` and `forceGitDeps`, as it already does `prefetchNpmDeps`.
2. All hooks build their argument lists with stdenv's `concatTo`, which handles both strings and arrays.
3. The nested npm runs in a separate process that sees only environment variables, and an environment variable can't hold a list. So `npmConfigHook` exports the flag lists `@Q`-quoted in `NIX_NPM_FLAGS`, `NIX_NPM_INSTALL_FLAGS` and `NIX_NPM_REBUILD_FLAGS`, and the patch `eval`s them back into arrays.

Side effects of 3:
- Even without structured attributes, the nested npm now also gets `npm*FlagsArray` flags set as shell arrays in hook code. Shell arrays can't be exported, so these never reached it before.
- `code-server` and `openvscode-server` enable the patch by setting `NIX_NODEJS_BUILDNPMPACKAGE` themselves, without `npmConfigHook`. Before, their nested npm read `npmFlags`, `npmInstallFlags` and `npmRebuildFlags` from the environment. Now it reads the new variables, which are unset for them, so it gets no flags. Neither package sets any of these attributes, so nothing changes for them.

## Testing

The commits were cherry-picked on nixos-unstable (2786a2a72088) to use the binary cache. The touched files are identical on staging. Only nodejs 24.22.2 was built.

In-tree packages affected by the PR:
- `knockoutcitylauncher` (structured attributes, optional Git dependency `register-scheme` with an install script): without the PR, npm drops `register-scheme` as a failed optional dependency. With it, the dependency is prepared and installed. Checked up to `npmConfigHook`, because the nodejs change makes its Electron build from source.
- `css-variables-language-server` (structured attributes, two-element `npmInstallFlags`): builds, and `npm ci` now also gets the second flag, `--include-workspace-root=false`.
- `ghui` (structured attributes, two-element `npmFlags`): builds, with both flags reaching npm.

`eez-studio` (#493671, with prebuilt Electron 43) fails at the base with the error above and builds at commits 3 and 4.

Each commit was also checked with a minimal package, built with and without structured attributes, before and after it:

1. Git dependency with a build script: the structured build fails before with `/setup: No such file or directory` and builds after.
2. `buildNpmPackage` with two-element `npmFlags`, `npmBuildFlags` and `npmInstallFlags`: before, the structured build passes only the first element of each. After, it passes both, and an element containing a space stays one argument. Builds without structured attributes behave as before.
3. `importNpmLock` with two-element `npmInstallFlags`: same result as 2.
4. Git dependency with two-element `npmRebuildFlags`: before, the structured build's nested npm gets none of them. After, it gets both. Builds without structured attributes behave as before.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547948
base-commit: df563b600c5b2170eca9fbf008f970cf8e0fd615
