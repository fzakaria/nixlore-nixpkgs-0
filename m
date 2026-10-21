From: "xcl0716" <xcl0716@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Bashka/init
Date: Wed, 21 Oct 2026 07:34:28 +0000
Message-ID: <576722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576722
X-GitHub-Login: xcl0716
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [bashka](https://github.com/dmtrKovalenko/bashka), a static analyzer for
`curl | bash` installation scripts. It parses shell scripts, follows piped
downloads across layers, and reports findings such as remote code execution,
plaintext HTTP downloads, credential theft, and privilege escalation before
anything runs.

The package builds from source with `rustPlatform.buildRustPackage` and runs
the upstream test suite (117 unit tests, 4 corpus tests, 23 e2e tests).

One e2e test is skipped via `checkFlags`:
`piped_install_captures_origin_and_update_reruns_it` relies on resolving the
origin command from stdin, which does not work in the Nix build sandbox. The
remaining 23 e2e tests still run.

### AI assistance

This is my first nixpkgs package. I used an AI assistant while working through
the process, mainly to interpret build errors and clarify workflow steps such as
obtaining `src.hash`/`cargoHash`, adding `curl` via `nativeCheckInputs` for the
test phase, and deciding how to handle the one e2e test that cannot run in the
sandbox. The package definition, the `checkFlags` rationale, and the maintainer
entry were reviewed and verified locally: the package builds with
`nix-build -A bashka`, `./result/bin/bashka --version` runs, and
`nix-build lib/tests/maintainers.nix` passes.
https://github.com/user-attachments/assets/1408e851-f142-4ee9-9e59-4b6e249bd6b0
https://github.com/user-attachments/assets/d14b1c05-b62d-4bb7-abd2-47185cbd788b
https://github.com/user-attachments/assets/cb34f6ce-0338-42de-8c02-74a89e8bfc08

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576722
base-commit: e644c07f341913bbe092cef7d665f9b3d0b17893
