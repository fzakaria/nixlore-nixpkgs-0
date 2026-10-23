From: "apetrov-dev" <apetrov-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openthread-border-router: enable RCP restoration
Date: Fri, 23 Oct 2026 08:10:01 +0000
Message-ID: <577705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577705
X-GitHub-Login: apetrov-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build otbr-agent with `OT_RCP_RESTORATION_MAX_COUNT=2`.

With OpenThread's default of 0, any RCP failure (e.g. a radio tx timeout) is fatal: otbr-agent exits, and the border router is down until systemd restarts it. With restoration enabled, RadioSpinel resets the RCP and restores its state in-process (`[W] P-RadioSpinel-: Trying to recover (n/2)`), so the agent keeps running.

2 is the value used by OpenThread's own POSIX build ([`script/cmake-build`](https://github.com/openthread/openthread/blob/main/script/cmake-build)) and by the [Home  Assistant OTBR add-on](https://github.com/home-assistant/addons/blob/master/openthread_border_router/Dockerfile).

Tested: I've run the same flag as an `overrideAttrs` on 2026.09.0 since 2026-10-07, on two border routers (x86_64 with an EFR32MG21 dongle, aarch64 with an EFR32MG21 RCP over UART). Over the last 14 days the x86_64 one logged ~320 in-process recoveries and no otbr-agent exits caused by the RCP. The aarch64 one logged 4 recoveries and no exits. The 2026.10.0 build from this PR has been built but not deployed.

AI disclosure: Claude Code (Claude Opus 5.5) found the flag's value upstream, wrote the change and drafted this description. I reviewed both and ran the change described above. The commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
                                                                        
───────────────────────────────────────────────────────────────────────────────────────────────────────

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577705
base-commit: 5fb6757a9e7212e823d17cb05488c06e560d0fbc
