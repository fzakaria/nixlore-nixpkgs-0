From: "AlJohri" <AlJohri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gemini-cli: 0.47.0 -> 0.67.0
Date: Fri, 30 Oct 2026 21:05:23 +0000
Message-ID: <581134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581134
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`package-lock.json` installs versions that exact workspace pins reject, so the offline npm install fails with `ENOTCACHED`. `postPatch` runs `align-pins-to-lock.mjs`, vendored from [numtide/llm-agents.nix](https://github.com/numtide/llm-agents.nix/blob/main/packages/gemini-cli/align-pins-to-lock.mjs) (MIT), which rewrites each exact pin to the version the lockfile resolves. It needs no per-release list, so it does not need changes at each bump. It stays until https://github.com/google-gemini/gemini-cli/issues/29820 is fixed.

Changelog: https://github.com/google-gemini/gemini-cli/releases/tag/v0.67.0

Commit and description written with Claude Code (claude-opus-5-5), reviewed by me.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581134
base-commit: e83904700e12cbfbb0979d9f9a321873f9eda107
