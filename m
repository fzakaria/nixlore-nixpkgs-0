From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pritunl-client: 1.3.4275.94 -> 1.4.4752.50
Date: Wed, 07 Oct 2026 06:18:50 +0000
Message-ID: <571193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571193
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Pritunl Client from 1.3.4275.94 to the latest release, 1.4.4752.50, and refreshes the source and both Go vendor hashes.

[Release notes](https://github.com/pritunl/pritunl-client/releases/tag/1.4.4752.50) describe an Electron copy-link fix and Flatpak improvements. [Changes since the packaged version](https://github.com/pritunl/pritunl-client/compare/1.3.4275.94...1.4.4752.50).

Validation on x86_64-linux, with Nix sandboxing enabled:

- `nix-build -A pritunl-client --arg config '{ allowUnfree = true; }' --no-out-link` passed.
- CLI `version` reports 1.4.4752.50; Bash completion generation and `bash -n` passed.
- Started the service unprivileged using its Flatpak mode with an empty temporary configuration and isolated Unix socket. CLI `list` successfully returned the empty profile table.
- The packaged Electron launcher opened its application page titled `Pritunl Client` and remained running, using Xvfb/X11, a temporary user-data directory, and the isolated service. No VPN connection was attempted.
- There are no dedicated `passthru.tests` or NixOS tests for this package.
- `nixpkgs-review` evaluated the full x86_64-linux package set against the exact upstream base and built the one affected package, `pritunl-client`, with zero failures and zero broken packages. Full generated report is attached as a comment.

Tested commit: `1184185c5e02b407bf4dc1de019c05dc6e8e759e`. Build and review base: upstream `e2ccecbf30866802b1db536246e0939eccbd7bfb`, the latest nixpkgs-unstable revision at validation time. This uses the cached channel base permitted by the contribution guide; the PR targets master. The package definition is unchanged between that base and master at preparation time. Tools: Nix 2.34.8 and nixpkgs-review 4.0.0.

Automation disclosure: prepared with nixpkgs-update/nix-update and Codex (GPT-6); Codex corrected the Go dependency hashes, ran validation, and drafted this description and the test report comment. The smoke test used a Python subprocess harness and Chromium's debugging endpoint to check the packaged application page. This is a draft awaiting the responsible contributor's review under the automation/AI policy; no human review is claimed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571193
base-commit: 43f27d9653e613193f89b835af97d081f575b6ee
