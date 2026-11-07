From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jaspr_cli: fix build and update to 0.23.5
Date: Sat, 07 Nov 2026 05:00:04 +0000
Message-ID: <584276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584276
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jaspr_cli` has never built on Hydra since it was merged in #491081, and its update script points at a version that does not exist. Both are fixed here, and the package is updated to the latest stable release.
Supersedes #584272, which was closed because nixpkgs-vet rejected the earlier approach of dropping `__structuredAttrs`. This version keeps the attribute and fixes the lock file symlink instead.

### Why it failed to build

`buildDartApplication` hands the pubspec lock file to `preConfigure` through `passAsFile`, and prepends a symlink step:
```nix
pubspecLockFile = builtins.toJSON pubspecLock;
preConfigure = args.preConfigure or "" + ''
  ln -sf "$pubspecLockFilePath" pubspec.lock
'';
passAsFile = [ "pubspecLockFile" ];
```
The package sets `__structuredAttrs = true;`. With structured attributes, Nix inlines `passAsFile` values into the attribute itself instead of writing them to a file and exporting a `*Path` variable, so `$pubspecLockFilePath` expands to the empty string and the build fails with
```
ln: failed to create symbolic link 'pubspec.lock' -> '': No such file or directory
```
Dropping `__structuredAttrs` fixes the build, but nixpkgs-vet rejects it as a regression ([NPV-167]), so the attribute stays and `pubspecLockFilePath` is pointed at the lock file that is already imported in the expression:
```nix
preConfigure = ''
  export pubspecLockFilePath=${./pubspec.lock.json}
'';
```
This is the same document `buildDartApplication` would have serialised into the `passAsFile` value. The `dart-*-hook.sh` hooks are unaffected: plain string and list attributes (`dartEntryPoints`, `packageConfig`, `dartCompileFlags`, `sdkSetupScript`, ...) are still exported by stdenv with structured attributes enabled — only `passAsFile` variables lose their file.

The underlying bug is in `pkgs/build-support/dart/build-dart-application/default.nix`, which could use `builtins.toFile` instead of `passAsFile` and work with both settings. That is not done here only because it changes every Dart derivation in nixpkgs. The same root cause explains the other Dart failures in #566956: `dart_frog_cli`, `mono_repo` and `webdev` also set `__structuredAttrs = true` and fail identically.

### Update script

The version regex was unanchored, so on the tag `jaspr_cli-v0.24.0-beta.0` it extracted `0.24.0` and tried to fetch a `jaspr_cli-v0.24.0` tag that does not exist. It is now anchored to the end of the tag:
```nix
--version-regex "$pname-v([0-9]+\.[0-9]+\.[0-9]+(\+[0-9]+)?)$"
```
It accepts `jaspr_cli-v0.23.5` and `jaspr_cli-v0.23.5+1` and rejects `jaspr_cli-v0.24.0-beta.0`.

Note: `nix-update` reads the GitHub releases feed, which currently only exposes pre-release tags for this monorepo, so the script reports "no version matched" instead of updating — the correct failure mode. `nix-update jaspr_cli --version <ver>` still bumps explicitly.

### Update 0.23.0 -> 0.23.5

Changelog: https://pub.dev/packages/jaspr_cli/changelog

No breaking changes are announced for this range. The dependency graph did change (`analyzer` 12.x, `cli_util` 0.5.x, `build_daemon` 4.1.4, new `dart_data_home`), so `pubspec.lock.json` was regenerated with `dart pub get` and converted with `yq`, giving the per-package `sha256` content hashes that `pub2nix` requires.

Diffstat
```
 pkgs/by-name/ja/jaspr_cli/package.nix       |  13 +-
 pkgs/by-name/ja/jaspr_cli/pubspec.lock.json | 200 +++++++++++++++-------------
 pkgs/by-name/ja/jaspr_cli/update.nix        |   4 +-
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - `jaspr --version` -> `0.23.5`, `jaspr --help` prints usage.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
    - `jaspr_cli.passthru.tests.help-text` and `.create-project` both build.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[NPV-167]: https://github.com/NixOS/nixpkgs-vet/wiki/NPV-167
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584276
base-commit: 4fdbb86dcb5aa12ffc1f7c4d3c40ca88890c0e9a
