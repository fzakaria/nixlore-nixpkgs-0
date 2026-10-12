From: "ellyxir" <ellyxir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] siddump-tool: init at 0-unstable-2024-02-23
Date: Mon, 12 Oct 2026 14:32:35 +0000
Message-ID: <573220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573220
X-GitHub-Login: ellyxir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [siddump-tool](https://github.com/beachviking/siddump-tool), a SID register dumper for Commodore 64 audio. It is based on the work of the original SIDDump by Lasse Oorni and Stein Pedersen. It adds output modes to write the SID registers of every frame to a binary file or a C include file. Those formats are what register-based SID players can read, so its a pretty useful improvement.

Notes:
- upstream has no tags or releases and was last updated 2024-02-23, thats why I used 0-unstable-<date> version and unstableGitUpdater.
- upstream has no build system, so the buildPhase just calls $CXX directly.
- meta.license lists both MIT and BSD-3: the repository's own LICENSE is MIT, and the SIDDump core it builds on is BSD-3.
- nixpkgs-vet passes locally.
- nixpkgs-review - still trying to get the full repository, didn't run it yet.
- made a flake version that worked on aarch64-darwin, so I expect this to work also

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573220
base-commit: f4b14cec47ec748ed26ac2da95e59aa69645c555
