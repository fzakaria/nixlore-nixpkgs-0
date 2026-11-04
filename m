From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aurral: 2.12.0 -> 2.13.0
Date: Wed, 04 Nov 2026 10:11:05 +0000
Message-ID: <583128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583128
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Aurral from 2.12.0 to 2.13.0. This release includes the upstream fix for the inbox test's expired concert date, which now breaks source builds of 2.12.0 ([upstream report](https://github.com/lklynet/aurral/issues/1515)), and fixes the non-portable test fixture shebangs reported in [#1329](https://github.com/lklynet/aurral/issues/1329).

[Release notes](https://github.com/lklynet/aurral/releases/tag/v2.13.0)

- Update the source and pnpm dependency hashes.
- Remove the shebang substitutions now handled upstream; no downstream date-fixture patch is needed.
- Limit Vitest to at most two workers, respecting a smaller `NIX_BUILD_CORES`, to avoid worker startup timeouts during concurrent Nix builds.
- Match upstream's `--max-semi-space-size=4` option when starting the server.
- Use `Restart=always` so a successful backup restore brings the service back after its clean shutdown. Add a NixOS regression test for SIGTERM restart and explicit manual stopping.

Validation: the package build passed all 2,877 unit tests and 117 integration tests. Treefmt and the NixOS service test pass; the service test checks startup, restart after the same SIGTERM used by restore, and that an explicit stop leaves the service inactive.

OpenAI Codex (GPT-6.1 Sol) assisted with the packaging changes, validation, and draft PR description.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583128
base-commit: 1ab556f1cd368902a072717bca523217ed60cca5
