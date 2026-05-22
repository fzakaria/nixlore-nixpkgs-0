From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] simit: init at 0.8.0
Date: Fri, 22 May 2026 08:56:34 +0000
Message-ID: <522962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522962
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `simit` 0.8.0, a semver-aware Git commit helper for Rust projects, from crates.io, with `__structuredAttrs = true`.

The runtime repair supplies Cargo, Clippy and Git as PATH fallbacks while preserving the caller's chosen toolchain, corrects the changelog link to upstream's `0.8.0` tag, and adds a dependency-free version-planning install check with an empty caller environment and PATH.

## Validation

At head `075a5132e4d1ba34821223eb2185e6da01456773`:

- Scoped treefmt, Nix parse and diff checks passed.
- [[Native PR validation](https://github.com/NixOS/nixpkgs/actions/runs/37874736697)](https://github.com/NixOS/nixpkgs/actions/runs/37874736697) and [[hosted package qualification](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37875328377)](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37875328377) passed.
- x86_64-linux, aarch64-linux and aarch64-darwin each built `simit`, passed **134 upstream tests with zero failures or ignored tests**, and passed the isolated install check (`package runtime-check: 0.1.0 -> 0.1.1`).
- Report digests, cache publication and anonymous cache readback were verified, including Cargo/Clippy/Git references. Changed-package discovery remained enabled.

A full-candidate Codex CLI review (`gpt-5.6-sol`) against target `1ea6f662` reported no current code findings. Native GitHub and maintainer review, disclosure reconciliation, and protected merge-queue qualification against the final head and target remain pending.

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [[NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)] in [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)].
  - [ ] [[Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)] at `passthru.tests`.
  - [ ] Tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)] or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)].
- [x] Tested basic functionality: current hosted install checks ran version planning with an empty caller environment on all three supported platforms. Wider manual feature coverage remains the historical author claim.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)], [[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)], [[maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)] and other READMEs.
- [ ] Follows the [[automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)].

> **Disclosure:** Earlier revisions disclosed OpenCode/MiMo assistance. The repair used OpenCode (GPT-6.1 Sol) and carries `Assisted-by: OpenCode (GPT-6.1 Sol)`. Code review used Codex CLI (`gpt-5.6-sol`); this description was condensed with ChatGPT. Historical disclosure and accountable human review remain to be reconciled.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/522962
base-commit: 1ea6f6628eaaf5a700116f01e1df40f0b2cf8f08
