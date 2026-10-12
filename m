From: "iskanred" <iskanred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ubridge: mark as Linux-only
Date: Mon, 12 Oct 2026 20:13:37 +0000
Message-ID: <573346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573346
X-GitHub-Login: iskanred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped macOS and Windows support in [uBridge 1.2.0](https://github.com/GNS3/ubridge/releases/tag/v1.2.0), but the package still advertises Darwin support.

Restrict `meta.platforms` to Linux to match upstream support. Version 1.2.3, its source hash, and the update script remain unchanged.

Validation: `nix-instantiate --parse` passed. No builds or runtime tests were run for this revision, which changes only platform metadata.

- Pin Darwin to 1.1.1, the final macOS-compatible release.
- Keep Linux on version 1.2.3.
- Run the update script against `x86_64-linux` so future updates do not change
  the Darwin pin.
- Document the upstream platform-support change.

Upstream announcement:
https://github.com/GNS3/ubridge/releases/tag/v1.2.0

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

AI assistance disclosure: OpenAI Codex (GPT-6) assisted with the final
change, syntax validation, commit message, and PR description.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573346
base-commit: 61ce4f045dd6ddf0f30aaa84ea3070977e10bb6f
