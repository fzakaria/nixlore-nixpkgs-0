From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] box2d: Actually run the tests again
Date: Sat, 10 Oct 2026 20:05:22 +0000
Message-ID: <572585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572585
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `doCheck` setting dropped during the 3.x bump, defaults is `false`
- cmake code doesn't use `add_test()`, so need to manually call the test binary
- hash results during `UpdateFallingHinges` are not the same across endiannesses, so restrict test running to little-endian

---

3.x bump happened in ebd1be41800cb26de0b2159c3ffb64a23d760bd9, CC @GaetanLepage

On BE:
```
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Starting Box2D unit tests
======================================
test passed: BitSetTest
  subtest passed: AABBTest
test passed: CollisionTest
condition false: data.hash == EXPECTED_HASH
condition false: result == 0
  subtest failed: MultithreadingTest
test failed: DeterminismTest
```
https://github.com/erincatto/box2d/blob/ac7c751eaeddbabdc1c4d41ae4f3a25d78627790/shared/determinism.c#L124

This makes `b2Hash` treat a struct as a byte array. The struct has further structs with floating-point values in them. The order of bytes that make up this data depends on the host's endianness, and there are only LE hashes in the tests, so the hash comparisons fail on BE.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] powerpc64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572585
base-commit: 934b29927ac7e2fab7483909da03cb5fbceeea77
