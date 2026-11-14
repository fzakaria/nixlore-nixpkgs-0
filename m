From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Sat, 14 Nov 2026 05:35:19 +0000
Message-ID: <587973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #585600.

Supersedes #587532, which had to be closed: its branch was force-pushed after the PR was closed, and GitHub refuses to reopen a PR in that state. Rebased onto current `master` (`e72a0b165`) at 2.4.1; the review from #587532 is addressed here (cross builds now use the same host-OS value instead of `"*"`, `--os` is quoted, and the `installPhase` comment says where the Windows executables come from).

The `node_modules` fixed-output derivation installs the prebuilts of **every** platform (`--os="*" --cpu="*"`), which is what keeps pushing `opencode` out of the binary cache. Where the bulk sits, measured on `x86_64-linux` at 2.2.6:

| `node_modules/.bun` (4.14 GiB) | size |
| --- | --- |
| no platform suffix (real deps) | 1.53 GiB |
| `linux-*` (x64/arm64/ia32/ppc64/s390x/…) | 1.31 GiB |
| `darwin-*` (x64/arm64) | 0.92 GiB |
| other OSes (win32/android/freebsd/openbsd/netbsd/sunos/aix) | 0.38 GiB |

At 2.4.1 on current `master` the FOD's narSize is 4,387,748,112 B (4.09 GiB) on `x86_64-linux` and 4,962,823,536 B (4.62 GiB) on `aarch64-darwin` — **both over Hydra's ~4 GiB output limit again**, so neither reaches `cache.nixos.org` (at 2.3.0 Linux was only 0.09 GiB under it). This is the third round of the same problem — #483037 and #549498 trimmed the same derivation back under the limit before.

Narrowing `--os` to the host OS drops 1.61 GiB on Linux and 2.68 GiB on Darwin, and keeps everything else:

- `--cpu="*"` stays, so the output is still byte-identical across architectures of one OS and one `outputHash` per OS still covers both — no third hash like #582675.
- Nothing needs another platform's prebuilts: the CLI compiles for the host, and `opencode-desktop` packages host-only (`npx electron-builder --dir`, `dist/mac-*` on Darwin).
- Cross builds use the same host-OS value: `--cpu="*"` already carries the target's prebuilts, `outputHash` throws for anything that is neither Linux nor Darwin, and nixpkgs has no darwin cross target — so keeping `"*"` for cross could only ever be checked against the wrong hash (it was: `pkgsCross.aarch64-multiplatform.opencode` failed with a fixed-output mismatch). The build phase of the cross `node_modules` derivation is now byte-identical to the native one.

**x86_64-linux, this branch (`4be993fae`):**
- `opencode-node_modules` narSize 4,387,748,112 → 2,662,690,680 B (2.48 GiB), at `/nix/store/h70qm7zwaidr9l6mgqj3pxz7bvwjv221-opencode-node_modules-2.4.1`, which is `sha256-6YbmA85jk5ag43cukmb+XNTEmxijyXZQ6SA8fFNa9Ks=`
- `nix-build . -A opencode` succeeds; `opencode --version` (v2.4.1) passes `versionCheckHook`
- `nix-build . -A opencode-desktop` succeeds

**aarch64-darwin, this branch (`4be993fae`), built on a Mac:**
- `opencode-node_modules` narSize 4,962,823,536 → 2,089,647,408 B (1.95 GiB), at `/nix/store/2v6vvyvg59a0hhbbifg9lh4f5505dkg7-opencode-node_modules-2.4.1`, which is `sha256-mQv7N7CZvutyXspDj1pfQi2PDFb0Shq4veRDyr34orA=`
- `nix-build . -A opencode` succeeds, `opencode --version` (v2.4.1) passes `versionCheckHook`
- `nix-build . -A opencode-desktop` succeeds

The "before" sizes come from building `master`'s unchanged derivation, which reproduced `master`'s own two hashes. Both "after" hashes and sizes match the ones @postlmc computed independently on `ab81668a399b`.

## AI assistance

Per the [automation/AI policy]: this PR (commit, summary and the measurements behind it) was produced with Claude Code (`claude-opus-5-5`) and pi 1.6.0 (`opencode-go/deepseek-v4.1-flash`); the commit carries the corresponding `Assisted-by:` trailers. The numbers above were produced by running the commands shown on the submitting machines and the submitter is accountable for them.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587973
base-commit: 100c673e7d8de4931c459c26696ccd8ea1e05e01
