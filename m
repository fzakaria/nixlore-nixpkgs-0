From: "aki05162525" <aki05162525@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mise: move cmake to nativeBuildInputs
Date: Wed, 21 Oct 2026 10:16:21 +0000
Message-ID: <576768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576768
X-GitHub-Login: aki05162525
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cmake` is a build-time dependency of `mise`: `flate2`'s `zlib-ng` feature pulls in `libz-ng-sys`, whose build script (`zng/cmake.rs`) builds a vendored `zlib-ng` with `cmake` unconditionally.

It is currently listed only in `nativeCheckInputs`. That works for the default build, because nixpkgs appends `nativeCheckInputs` to `nativeBuildInputs` when `doCheck` is enabled -- which is why Hydra is green today. But it means the package only builds while its tests are enabled. With `doCheck = false` the build fails within seconds:

    error: failed to run custom build command for `libz-ng-sys v1.1.29`
    ...
    failed to execute command: No such file or directory (os error 2)
    is `cmake` not installed?

Reproduced on `aarch64-darwin` with:

    nix-build -E 'with import ./. { }; mise.overrideAttrs (_: { doCheck = false; })'

Inspecting the two derivations: with checks disabled the current package pulls in no `cmake` at all, while with this change `cmake` is an input either way.

This moves `cmake` to `nativeBuildInputs`. The default build is unaffected.

Verified on `aarch64-darwin`: the patched package builds, passes `checkPhase`, `passthru.tests` (`version` and `usageCompat`) build, and the resulting binary runs.

I have not tested Linux. `libz-ng-sys` invokes `cmake` unconditionally in its build script, so I would expect the same to apply there, but I have not confirmed it.

Disclosure: this description was drafted with Claude Code (claude-opus-5). The change itself is a one-line move of `cmake`, which I reviewed, and I ran the build verification locally.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576768
base-commit: ea03dba0d8caa8cf2454f935ee9bfddf5829be0d
