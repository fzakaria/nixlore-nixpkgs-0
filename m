From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: run tests in parallel
Date: Mon, 26 Oct 2026 04:22:32 +0000
Message-ID: <579076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579076
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~stacked on top of #579040, as i need that for tests to pass at all.~~ that was merged, so rebased. is no longer stacked.

see https://github.com/openssl/openssl/blob/a752594ed84476fbb516b0f43e15de513dcd4a14/test/README.md. openssl has supported running the test suite in parallel for some time, but we did not utilize this since it did not align with our standard mechanisms (make -jN). this led to the test suite being *extremely* serial and painful to run. by setting `HARNESS_JOBS`, we can actually use parallelism here.

there is some workarounding we have to do here, as openssl does not support parallel tests with `VERBOSE` set. when guessing make targets, `pkgs/stdenv/generic/setup.sh` sets this `VERBOSE=y`, so to avoid this, we manually specify the `checkTarget` and use `VERBOSE_FAILURE_PROGRESS` as our logging option.

on my x86_64-linux machine with `--cores 16`, this brings the check phase down from about fifteen minutes to two (though there's a decent bit of run-to-run variance).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (`openssl_3_5`, `openssl_4_1`)
  - [x] aarch64-linux (`openssl_3_5`, `openssl_4_1`)
  - [ ] aarch64-darwin (built the first `openssl_3_5` in stdenv)
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579076
base-commit: 261e1b350177018a94e8f3f6c28557d4893fcfc0
