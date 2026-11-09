From: "Cosipa" <Cosipa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Mon, 09 Nov 2026 22:38:29 +0000
Message-ID: <585745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream release: https://github.com/token2/fido2-manage/releases/tag/0.2.3

Big changes from upstream, a full rewrite of the frontend code. Before it was shell/python, now it is rust/tauri, and they have also added new functionality, such as PIV management.

Tested most of the functionality on Linux, with Token2 hardware security tokens.

I have moved the patched libfido2 build into a separate helper package and added a new one for the bundled PIV tools:

 - `libfido2-token2`: builds upstream's patched libfido2 1.15.0 with transport and JSON patches for Token2 devices.
 - `token2-piv-tool`: builds the bundled PIV library and CLI.

The package also exposes the companion CLI tools, including the new token2-piv-tool.

The Darwin derivation evaluates, but build and runtime testing requires a Darwin system, I can't test that myself, ideally somebody else steps in to test this on a Mac.

I use this program on a daily basis, and will keep it maintained. I have added myself to the maintainers list on the package itself, as well as the nixpkgs maintainers list.

> AI assistance: pi (OpenAI gpt-6 astra) assisted with packaging. I reviewed the code thoroughly and tested the result on Linux with hardware security keys (as stated above).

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
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585745
base-commit: 38d27836fdac5014b200bdc81a3413e07c1e31fe
