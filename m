From: "wenjinnn" <wenjinnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jdt-language-server: 1.61.0 -> 1.62.0
Date: Tue, 20 Oct 2026 13:40:30 +0000
Message-ID: <576409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576409
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update jdt-language-server from 1.61.0 to 1.62.0 and use JDK 25 to launch it.

The Eclipse bundles shipped with 1.62.0 require JavaSE 25. The existing Nix wrapper pins the launcher to the default JDK 21, which causes OSGi bundle resolution to fail at startup. Pinning the launcher to `jdk25` addresses that runtime requirement.

Upstream changelog: [jdt-language-server 1.62.0](https://github.com/eclipse-jdtls/eclipse.jdt.ls/milestone/154?closed=1)

This PR supersedes #574513.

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

Verification: Nix parsing, evaluation, and `nix build .#jdt-language-server --no-link` passed on x86_64-linux. The package was tested from Neovim and completed a full LSP handshake (tested by the maintainer).

AI assistance was used to prepare this contribution (Pi, `openai-codex/gpt-6-luna`). The fix commit includes the required `Assisted-by` trailer.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixpkgs/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576409
base-commit: 02c087f3fe673c9e317f206a627cb6b910336dbe
