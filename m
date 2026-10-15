From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libddwaf: init at 2.1.0
Date: Thu, 15 Oct 2026 17:42:19 +0000
Message-ID: <574535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574535
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initialize package [libddwaf 2.1.0](https://github.com/DataDog/libddwaf/releases/tag/2.1.0), Datadog's web application firewall library, for consumers needing its C API (newer versions of [phpExtensions.datadog_trace](https://search.nixos.org/packages?channel=unstable&query=datadog#show=phpExtensions.datadog_trace).)

Related: #566330

The package uses Nixpkgs' RapidJSON and a dynamically linked C++ runtime. The RapidJSON patch follows the new vendored include location in 2.1.0. The source tag follows `finalAttrs.version`; the hexadecimal ELF build ID is derived from the source hash, so no separate commit hash needs updating. Upstream's test suite remains disabled because its CMake setup downloads test dependencies; the included C consumer test checks compilation, linking, loading, and the installed library's version.

AI assistance: Codex (GPT-6) adapted the original package, ran validation, and prepared the commit and PR text. Verification uses Nix builds, the C consumer test, nixfmt, maintainer validation, and nixpkgs-review.

Validation on x86_64-linux (Nix 2.34.9):
```console
nix-build -A libddwaf -A libddwaf.tests.link --no-out-link
# passed; C consumer prints 2.1.0
nixfmt --check pkgs/by-name/li/libddwaf/package.nix
# passed
nix-build lib/tests/maintainers.nix --no-out-link
# passed
git diff upstream/master...HEAD --check
# passed
```
`readelf -n` confirms build ID `8a14bae753fe66d8638509faa36beb57b8473f1e`; `readelf -d` confirms dynamic dependencies on `libstdc++.so.6` and `libm.so.6`.

`nixpkgs-review` 4.0.0 passed against upstream master `17cab785861231c55edc93da70f9f011a84a3d60`: one added package (`libddwaf`) and one test (`libddwaf.tests.link`) built, no failures. That full dependency review tested `c6677137bcb1ec16223d83266295afe76918b7eb`. After switching the source fetch to the version tag and deriving the build ID from the source hash, the package build, C consumer test, formatting check, diff check, and large-array/JSON smoke test were rerun successfully on `91afc6f784b7`. The full dependency evaluation was not repeated for this adjustment.
```console
nixpkgs-review rev HEAD --no-shell --print-result --remote upstream --branch master --tests
```
An additional Python ctypes smoke test against the installed library successfully created a 65,536-element array and checked its reported size and parsed a JSON map containing an array. Other platforms and the upstream unit suite have not been tested.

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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574535
base-commit: f3341a29e78e0901f5258a1976b5c6ce3c739e74
