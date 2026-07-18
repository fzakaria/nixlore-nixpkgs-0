From: "medetcan" <medetcan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cline: init at 3.0.44
Date: Sat, 18 Jul 2026 14:10:52 +0000
Message-ID: <543246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543246
X-GitHub-Login: medetcan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds the [Cline](https://cline.bot) CLI (`cline`) — an autonomous coding agent for the terminal.

Cline's CLI is distributed as standalone [Bun](https://bun.sh)-compiled binaries published to npm as per-platform packages (`@cline/cli-<os>-<arch>`), with a thin `cline` wrapper package that resolves the correct binary via `optionalDependencies`. This derivation fetches the prebuilt platform binary directly from npm and wraps it, following the same approach already used by `claude-code` (which is architecturally identical — also a Bun-compiled binary).

Notes:
- The binary resolves adjacent asset directories (`cline-hub/webview`, `extensions`) relative to `process.execPath`, so the binary and assets are installed together under `$out/libexec/cline` and wrapped.
- Linux: `autoPatchelfHook` patches the ELF; `libsecret` (dlopen'd for secret storage) is provided via `LD_LIBRARY_PATH`.
- Darwin: the shipped linker-signed ad-hoc signature is invalidated on copy into the store (macOS SIGKILLs it), so `autoSignDarwinBinariesHook` re-signs it.
- `dontStrip = true` because the embedded Bun runtime must not be stripped.
- The built-in self-updater is disabled (`CLINE_NO_AUTO_UPDATE=1`) since the store is immutable.
- `x86_64-darwin` is intentionally excluded (support dropped in nixpkgs).

## Things done

- Built and ran `cline --version` / `cline --help` on `aarch64-darwin` (native) and `aarch64-linux` (via container).
- Verified ELF interpreter/NEEDED patching and `libsecret` resolution on Linux.
- Verified webview/extensions assets are installed and resolved.
- `nixfmt-rfc-style` applied.

- [x] Built on platform(s):
  - [x] aarch64-darwin
  - [x] aarch64-linux
  - [ ] x86_64-linux (evaluated; not built)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (leaf package, N/A)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (new package)
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543246
base-commit: 2532a2b3ed9f6794289a81dc8b8765afb8735f58
