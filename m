From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] orca-ade: init at 1.4.285
Date: Tue, 01 Dec 2026 21:59:53 +0000
Message-ID: <596304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596304
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds [Orca](https://github.com/stablyai/orca), an IDE for running many coding agents in parallel (git worktrees, terminals, worktree-scoped memory).

Upstream publishes only Electron artifacts — there is no from-source build path (bun + a patched pnpm workspace + electron-builder native hooks), so this repacks the official `orca-ide_<version>_amd64.deb` instead of compiling; `sourceProvenance = binaryNativeCode` is set accordingly. Only `x86_64-linux` is packaged (upstream's other artifacts are macOS).

Smoke test:
```
nix build .#orca-ade && ./result/bin/orca-ade --version    # 1.4.285
```
Installs `bin/orca-ade` (GUI), `bin/orca-ide`, `bin/orca` (CLI) and a desktop entry.

Adds a `sergioia-dev` maintainer entry (separate commit).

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
Assisted-by: pi (deepseek-flash) — derivation, maintainer entry and this description were drafted with an LLM and reviewed by me; the build and the `--version` smoke test above were run locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596304
base-commit: 4246885e2ead69bb4dcad400fe27efc3ea3b2b4d
