From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Fri, 03 Apr 2026 02:04:28 +0000
Message-ID: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to support `mix compile.surface` or `Fine.include_dir()`.

Used by https://github.com/NixOS/nixpkgs/pull/550073

~Default `erlangDeterministicBuilds` to `false`
because it breaks apps using Surface
and does not improve determinism within a sandboxed nix build which always builds in the same path anyway.~
EDIT: keep `erlangDeterministicBuilds` to `true` by default because it apparently increases the closure size.

Yet, disabling `erlangDeterministicBuilds` is not enough for `mix compile.surface` to work across packages, as it:
- needs to access the content of the source path of the dependencies,
- and, uses as source path the actual path where the dependencies were built.

Since `beamCopySourceHook` only copies `$src` into `$out/src`, that is not enough: `module_info/1` will return a path in `/build/source` instead of a path in `$out/src`,
therefore build into `$out/src`, which will remain reachable after the build.

Issue: https://github.com/surface-ui/surface/issues/762

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506184
base-commit: 8150a7429783f648af04357ff3ed1f2e32d2ac98
