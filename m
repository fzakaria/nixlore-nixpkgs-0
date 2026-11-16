From: "ryoppippi" <ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pnpm_12: 12.9.0 -> 12.21.0
Date: Mon, 16 Nov 2026 12:36:43 +0000
Message-ID: <588992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588992
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `pnpm_12` from 12.9.0 to 12.21.0: https://github.com/pnpm/pnpm/releases/tag/v12.21.0

- 12.21.0 links `libzstd` through `zstd-sys`, which finds it with pkg-config. The build failed with `No package 'libzstd' found`, so `zstd` is now in `buildInputs`.
- 12.21.0's `Cargo.lock` has `webpki-root-certs` 1.0.12 and `rustls-webpki` 0.103.17, newer than the 1.0.10 and 0.103.16 that `12-bump-webpki.patch` pinned. The patch is removed.

`pnpm_12` was still at 12.9.0 on `master` and `nixpkgs-unstable`. A project that sets `lockfile.format: v13` in `pnpm-workspace.yaml` needs pnpm 12.10.0 or later to read the file, so with 12.9.0 pnpm fails to parse `pnpm-workspace.yaml` before it can switch to the version in `packageManager`.

Disclosure: I used Claude Code (an LLM-based tool) to prepare this change, including running `nix-update`, finding the `zstd` build failure and drafting this description. I reviewed the diff and I am accountable for it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`pnpm --version` prints 12.21.0)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. (`pnpm_12.tests.version`; `tests.pnpm` not run)

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588992
base-commit: 17bf8baea93f2499f9b12d94a5df3c981f571c13
