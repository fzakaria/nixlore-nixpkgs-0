From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libhwy: Extend EMU128 borked status to GCC16 on powerpc64-linux
Date: Wed, 04 Nov 2026 13:40:07 +0000
Message-ID: <583192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583192
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With it enabled, a test in Highway itself is borked (https://github.com/google/highway/pull/3024#issuecomment-4353363794, https://github.com/google/highway/pull/3027#discussion_r3176165520), and it causes >140 tests to become borked in `libjxl`'s test suite.

Implemented this as an always-applied patch that with a placeholder that can be `replaceVars`'d to avoid bitrot - on platforms that aren't powerpc64-linux, we just insert back the original value. This felt more robust than using `substituteInPlace`. Likely needs to be adjusted on a future bump: https://github.com/google/highway/commit/9053887f8bdba3fee7eb26148e2a752f7835341f

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  Everything I do is 100% Human :green_heart:, `#NoAI`
- Built on platform:
  - [x] x86_64-linux
    (causes rebuilds to avoid bitrot, functionally no-op though)
  - [ ] aarch64-linux
  - [x] powerpc64-linux
    (no more test failures in `libhwy` or `libjxl`)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583192
base-commit: dce2f3a0fbf7e185a9768a214e209e3b53b862cd
