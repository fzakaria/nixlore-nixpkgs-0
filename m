From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claude-code: keep Darwin builds sandboxed
Date: Thu, 24 Sep 2026 20:21:50 +0000
Message-ID: <566625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566625
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With strict Nix sandboxing enabled on Darwin, a package may not ask to build outside the sandbox. Claude Code still has that exception, so an uncached package build is rejected under `sandbox = true`. This concerns installing the Nix package when it is not already in a binary cache. It is not a failure to compile Claude Code, which this package installs from a published binary.

This PR removes the exception now that the current binary passes the version check inside the sandbox. The check itself is unchanged.

OpenAI Codex (GPT-6) helped investigate and test this change and prepare this description. The contributor reviewed the change and description.

## Evidence

The [original discussion](https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3355985426) reported Bun failing to initialize Segmenter during a sandboxed version check. That was the reason to allow the Darwin package outside the sandbox. The current 2.1.280 package built with strict sandboxing enabled and passed its existing version check. The installed executable returned `2.1.280 (Claude Code)`. A reviewer also reported a successful independent nixpkgs review. This supports removing the old exception. It does not claim to fix a current Claude runtime crash.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. `claude --version` returned 2.1.280 on aarch64-darwin.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. AI use is disclosed above and in the commit trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566625
base-commit: af281f96cee7512b4e89748c86881d8dcaeb64ea
