From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: run build-platform tools in patch hooks and src.postFetch
Date: Wed, 02 Dec 2026 21:57:27 +0000
Message-ID: <596821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596821
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages run tools such as `${lib.getExe jq}` or `${moreutils}/bin/sponge` in `prePatch`, `postPatch` or `src.postFetch`. Those interpolations resolve to packages built for the host platform, so cross builds cannot run them.

- If the hook runs only in the package's own derivation, the tool is now called by name from `nativeBuildInputs` (added where missing).
- Where a hook runs in another derivation that does not get those `nativeBuildInputs`, the tool is interpolated from `buildPackages` instead. There are three such cases:

   - `buildNpmPackage` reruns the patch hooks in `npmDeps`.
   - `microsoft-rush` passes its `postPatch` to `fetchPnpmDeps`.
   - `src.postFetch` runs inside the fetcher.

   Like `npmDeps` and `pnpmDeps`, `src.postFetch` runs in a fixed-output derivation whose output path is the same for native and cross builds. The failure only shows when that path is not already in the store or a binary cache[^1].

[^1]: This is why the first repro above uses `--check`.

Both kinds of failure are cheap to reproduce on master. For a hook that now interpolates its tool from `buildPackages`:
```
nix-build --check --no-out-link -E '(import ./. { }).pkgsCross.aarch64-multiplatform.matrix-alertmanager.npmDeps'
```
```
/nix/store/mcpp5kj93rh041ld46whln5s1rjapxn6-stdenv-linux/setup: line 263: /nix/store/0922sr384jnawcrylxjddszqzy6hg110-jq-aarch64-unknown-linux-gnu-1.8.2-bin/bin/jq: cannot execute binary file: Exec format error
```
For a hook that now calls its tools by name:
```
nix-build --no-out-link -E '(import ./. { }).pkgsCross.aarch64-multiplatform.zammad.src'
```
```
/nix/store/mcpp5kj93rh041ld46whln5s1rjapxn6-stdenv-linux/setup: line 266: /nix/store/0922sr384jnawcrylxjddszqzy6hg110-jq-aarch64-unknown-linux-gnu-1.8.2-bin/bin/jq: cannot execute binary file: Exec format error
/nix/store/mcpp5kj93rh041ld46whln5s1rjapxn6-stdenv-linux/setup: line 266: /nix/store/r3cgrywrwxszqfimdb44adr0b6vsbkl3-moreutils-aarch64-unknown-linux-gnu-0.70/bin/sponge: cannot execute binary file: Exec format error
```
With this PR both build. The commands assume a build platform other than `aarch64`, such as `x86_64-linux`.

`manuf` and `pragtical` also read platform-independent data files from `wireshark-cli` and `cacert` in their hooks. `wireshark-cli` and `cacert` now come from `buildPackages` too, which avoids cross-building them just for a data file.

Natively `buildPackages.X` is `X`, so the `buildPackages` and `pythonOnBuildForHost` changes rebuild nothing.

Tools run in other phases are not covered here.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596821
base-commit: 85a37ede3cf2682ce94f9a619650ee5e1ae8f9d6
