From: "aur3l14no" <aur3l14no@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustic: use system aws-lc and zstd on darwin too
Date: Tue, 10 Nov 2026 02:01:11 +0000
Message-ID: <585860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585860
X-GitHub-Login: aur3l14no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #537108 forces system libraries in `cargoSetupHook`, rustic needs `aws-lc` and `zstd` from nixpkgs. #585155 added them for Linux only, so on aarch64-darwin the build still fails:
```
AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
```
This moves `aws-lc` and `zstd` out of the Linux-only list; only `fuse3` stays Linux-only. The order is chosen so the x86_64-linux and aarch64-linux derivations are unchanged (same `drvPath` before and after), so this only rebuilds on darwin.

Tracking: #570938, #570944

Verification: built on aarch64-darwin; `rustic --version` runs and `otool -L` shows it linking nixpkgs' `libcrypto-awslc` and `libzstd`. The Linux `drvPath`s were compared with `nix eval` rather than built.

AI disclosure: this change, the commit message and this description were prepared with Claude Code (Claude Opus 5.5), which also ran the builds and checks above. Opened as a draft until I have reviewed it myself.

-->

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585860
base-commit: 68060cbcdcd18f8d4714a21156507dbaeb06663d
