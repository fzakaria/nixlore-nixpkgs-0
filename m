From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Sat, 11 Jul 2026 11:36:52 +0000
Message-ID: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implement the `disabled` functionality with `meta.problems.unsupportedPython` (whose `kind = "broken"`) instead of the ugly and buggy `lib.extendDerivation`.

For backward compatibility and smooth transition and backporting, this PR is implemented in two parts:
1. Implement the `disabled` functionality and preserve partial `passthru.derivation` overriding while prioritise user-set/overridden `meta.problems.unsupportedPython`:
   - Set the `passthru.disabled` attribute to true iff the argument `disabled` is true or the argument `meta` has `problems.unsupportedPython`.
   - Set `meta.problems.unsupportedPython` if `finalAttrs.passthru.disabled` is true or the argument `meta` has `problems.unsupportedPython`.

   Such design ensures that existing packages will evaluate the same way while also make backported packages with `meta.problems.unsupportedPython` set work as expected, and is suitable for backporting.
2. Make `meta.problems.unsupportedPython` the sole entry for unsupported-Python-interpreter mark's `<pkg>.overrrideAttrs` overriding, making `passthru.disabled` reference `finalAttrs ? meta.problems.unsupportedPython`.
   Even if we currently don't promise a stable `<pkg>.overrideAttrs` interface, it might still be used somewhere, making this part unsuitable for backporting.
   This part also include documentation changes and release note entry that deprecates `passthru.disabled`, making it backward incompatible.

## Things done

- Built on platform: (No rebuilds aside from documentation-related packages)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/540720
base-commit: 8b817ba37b24088adaf73fda8b759aeda72d6652
