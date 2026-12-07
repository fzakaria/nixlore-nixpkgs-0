From: "spacedough" <spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geogebra6: 6-0-794-0 -> 6-0-804-0, darwin 6-0-938-0
Date: Mon, 07 Dec 2026 23:47:34 +0000
Message-ID: <599010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599010
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Description

Update `geogebra6` and fix the reason the previous attempt (#486962) stalled.

The Linux and macOS builds of Classic 6 have diverged:

| platform | nixpkgs | latest upstream |
|---|---|---|
| x86_64-linux | 6-0-794-0 | 6-0-804-0 (2023-10-04, line frozen) |
| darwin | 6-0-794-0 | 6-0-938-0 (2026-11-30) |

The package shared one `version` for both platforms, so it could only ever be correct for one of them. This adds a separate `darwinVersion` and sets it on the darwin derivation, so `geogebra6.version` (Linux) and the darwin package version are both accurate.

I also refreshed both `web.archive.org` fallbacks rather than dropping them. That was the main review objection on #486962 ("download.geogebra.org keeps only 4 last versions"), and it matters most for darwin: 6-0-938-0 will roll off the origin within a month, and the 794 fallback no longer matches. Both new snapshots were verified to return the full files (111,009,113 and 213,737,098 bytes).

Download directory: https://download.geogebra.org/installers/6.0/

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nix-build -A geogebra6` succeeds on x86_64-linux. I did not launch the GUI — no display in my environment — and I have no macOS machine, so the darwin build is untested beyond the hash.

One thing worth a maintainer's opinion: the Linux build of Classic 6 has been frozen upstream since October 2023 and runs on whatever `electron` nixpkgs provides (currently 43). If it turns out that combination is broken, dropping the Linux half and keeping darwin-only may be the better call. I've kept it working as-is rather than change scope.

/cc @sikmir @voidless

Assisted-by: opencode (DeepSeek V4.1 Flash Free)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599010
base-commit: d4811933749911b7bb2e806c4cba73a3f3ecee3b
