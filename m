From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] python3Packages.pythonMetadataCheckHook: init
Date: Wed, 17 Jun 2026 20:51:17 +0000
Message-ID: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hook is supposed to check (for now) that the version in `*.dist-info/METADATA` is the same as what's specified in the derivation.
The rationale for this is that a `pyproject.toml` often specifies `dynamic = ["version"]` which leads to a version of `0.0.0` unless patched manually.
Since the hook uses `importlib.metadata.version("$pname")` it also checks that the pname is plausible (it could belong to a dependency instead). But doesn't check whether it's correctly normalized.
In the future the hook can compare even more metadata.

Note that e.g. `importlib.metadata.version('flit-core')` works because the function normalizes the distribution name to `flit_core`.

Questions to answer:
* Should this be part of one of the existing hooks?
* Do we run it by default after fixing (lots of) breakage on python-updates?
* Should this rather be implemented like the `pythonRuntimeDepsCheckHook` which parses `METADATA` manually?

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532778
base-commit: d0e90fac00020358ea108e65f00ea62fa25c3d2e
