From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Fri, 13 Nov 2026 06:36:15 +0000
Message-ID: <587532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587532
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `node_modules` fixed-output derivation installs the prebuilts of **every** platform (`--os="*" --cpu="*"`), which is what has pushed `opencode` out of the binary cache again. Measured on `x86_64-linux` for 2.2.6:

| `node_modules/.bun` (4.14 GiB) | size |
| --- | --- |
| no platform suffix (real deps) | 1.53 GiB |
| `linux-*` (x64/arm64/ia32/ppc64/s390x/…) | 1.31 GiB |
| `darwin-*` (x64/arm64) | 0.92 GiB |
| other OSes (win32/android/freebsd/openbsd/netbsd/sunos/aix) | 0.38 GiB |

The FOD's narSize is 4,460,220,024 B (4.15 GiB), over Hydra's ~4 GiB output limit, so Hydra fails it with `Output limit exceeded` and neither `opencode` nor `opencode-desktop` (which inherits the same FOD) has been in `cache.nixos.org` since 2.2.1 — fixes #585600. This is the third round of the same problem: #483037 and #549498 trimmed the same derivation back under the limit before.

Narrowing `--os` to the host OS drops 1.65 GiB and keeps everything else:

- `--cpu="*"` stays, so the output is still byte-identical across architectures of one OS and one `outputHash` per OS still covers both — no third hash like #582675.
- Nothing needs another platform's prebuilts: the CLI compiles for the host, and `opencode-desktop` packages host-only (`npx electron-builder --dir`, `dist/mac-*` on Darwin).
- Cross builds use the same host-OS value: `--cpu="*"` already carries the target's prebuilts, `outputHash` throws for anything that is neither Linux nor Darwin, and nixpkgs has no darwin cross target — so keeping `"*"` for cross could only ever be checked against the wrong hash (it was: `pkgsCross.aarch64-multiplatform.opencode` failed with a fixed-output mismatch). The build phase of the cross `node_modules` derivation is now byte-identical to the native one.

**x86_64-linux, this branch (`5d946d835`):**
- `opencode-node_modules` narSize 4,460,220,024 → 2,695,257,416 B (2.51 GiB)
- `nix-build . -A opencode` succeeds; `opencode --version` passes `versionCheckHook`, and `result/bin/opencode --help` runs
- `nix-build . -A opencode-desktop` succeeds, `autoPatchelfHook` resolves every dependency

**aarch64-darwin, this branch, built on a Mac:**
- `opencode-node_modules` narSize 4,460,220,024 → 2,203,573,800 B (2.05 GiB)
- `nix-build . -A opencode` succeeds, `opencode --version` passes `versionCheckHook`
- `nix-build . -A opencode-desktop` succeeds: electron-builder packages `OpenCode.app`, `rcodesign` signs it, and the darwin-arm64 `node-pty` prebuilts are still installed, so `--os=darwin --cpu=*` carries everything the desktop app needs

That closes the loop on the second platform: Darwin was 4.15 GiB as well, and leaving it on `"*"` would have kept macOS uncached — which is where #585600 was reported.

## AI assistance

Per the [automation/AI policy]: this PR (commit, summary and the measurements behind it) was produced with pi 1.5.2, primary model `opencode-go/deepseek-v4.1-flash`; the commit carries the corresponding `Assisted-by:` trailer. The numbers above were produced by running the commands shown on the submitting machine and the submitter is accountable for them.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587532
base-commit: 5803354f3546428990e48db6f518a58f1bfd7cfb
