From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Sun, 25 Oct 2026 17:20:45 +0000
Message-ID: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unified-memory-framework` fails its check phase on Hydra since its last two builds ([350308360](https://hydra.nixos.org/build/350308360), [349619746](https://hydra.nixos.org/build/349619746)): five IPC tests are reported as `BAD_COMMAND` with `exec format error`.

The IPC test scripts (`test/ipc_*.sh`) put `#!/bin/bash` after the license header, so it is not a shebang and ctest's direct exec fails with `ENOEXEC`. This applies the upstream fix that moves the shebangs to the top (oneapi-src/unified-memory-framework#1618, not yet released) and runs `patchShebangs --build test`, since `/bin/bash` does not exist in the sandbox.

The second commit, from @Skyb0rg007, fixes an intermittent failure: several file provider tests share a backing file name in the same working directory and race when ctest runs them in parallel.

This unblocks `intel-llvm`, which depends on it. The `intel-llvm` Sphinx warnings fix that was here before is dropped in favour of #578539, which carries the same change.

Drafted with the help of an LLM (Claude Code), disclosed per the automation/AI policy.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578908
base-commit: c47d55c217666bd493f4f76892fd8721050bcc8c
