From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] pnpm_12: 12.9.0 -> 12.18.0
Date: Thu, 05 Nov 2026 18:53:11 +0000
Message-ID: <583739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583739
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two pnpm commits, followed by one commit per affected package:

1. **pnpm_12: 12.9.0 -> 12.18.0**
   Changelog: https://github.com/pnpm/pnpm/releases/tag/v12.18.0
   Drops `12-bump-webpki.patch`: 12.18.0 already ships rustls-webpki 0.103.16 and webpki-root-certs 1.0.10, the two bumps the patch was added for.

2. **pnpm_12: fix bin shims in the darwin sandbox**
   Every `node_modules/.bin` shim written by pnpm 12 fails in sandboxed aarch64-darwin builds:

   node_modules/.bin/tsc: line 30: sed: command not found
   node_modules/.bin/tsc: line 50: cd: : No such file or directory

The shim's `run_helper` uses `command -p -v` to decide whether a helper (`sed`, `readlink`, `uname`) is on the system default path. The bash 3.2 that macOS ships as `/bin/sh` answers `command -p -v` from `PATH`, so it finds the Nix-provided `sed` and then runs `command -p sed`, which resolves to `/usr/bin/sed`. The darwin sandbox denies access to it. The patch checks `/usr/bin` and `/bin` directly instead, so a helper the sandbox hides falls back to the `node_modules`-filtered `PATH`. This keeps upstream's protection against a dependency's bin standing in for a helper.

The patch applies to `pnpm_12` only; `generic-rust.nix` gains a `patches` argument for it.
Upstream issue: https://github.com/pnpm/pnpm/issues/17750 (macOS counterpart of pnpm/pnpm#16377, fixed for Linux in pnpm/pnpm#16379).
Found while updating n8n: #583675.

Testing:
- A minimal pnpm project with a local dependency that has a bin, run via `pnpm run`, both directly and through a symlinked shim: fails on aarch64-darwin (sandboxed) without the patch and passes with it. It also passes on x86_64-linux.
- n8n 2.46.6 (#583675) builds on aarch64-darwin with this pnpm and without the shim workaround in that PR; its `pnpmDeps` hash is unchanged.

3. **Hash updates for the 16 `pnpm`/`pnpm_12` users** (one commit per package)
   pnpm 12.15.0 ([pnpm/pnpm#17092](https://github.com/pnpm/pnpm/pull/17092)) changed the store index: a new `package_index_alias` table, a `tarIntegrity` field on every entry, and a recorded `manifest` for git-hosted dependencies. `fetchPnpmDeps` hashes fetched with pnpm 12.9 don't reproduce with 12.18, so this PR updates every package on `pnpm`/`pnpm_12` (found by evaluating each `fetchPnpmDeps` user), plus the `tests.pnpm.pnpm_12_v5{,_gvs}` hashes in the version bump commit.

   aurral, authelia, bash-language-server, cf, elk, froide, gradient, grimmory, heroic-unwrapped, ironcalc, misskey, podman-desktop, t3code, typescript-language-server, umami, zulip

   The 12 of them still on `fetcherVersion = 4` move to `5`: v4 leaves pnpm's global virtual store (`v11/links`) in the archived store, which pnpm creates on darwin only, so their v4 hashes differed between platforms. All new hashes were fetched fresh and match on x86_64-linux and aarch64-darwin; cf was checked on aarch64-darwin only, because its `pkg.pr.new` dependency could not be resolved on my x86_64-linux builder.

   Packages on `pnpm_9`/`10`/`11` are unaffected. The 16 packages above get new `pnpmDeps` outputs, so Hydra refetches their dependencies; they rebuild anyway because of the pnpm bump.

Known, pre-existing failures (also on master, not caused by this PR): `tests.pnpm.pnpm_12_v4` (platform-dependent, the v4 issue above) and `tests.pnpm.pnpm-workspaces`.

AI disclosure: the investigation, patch, and commits were prepared with Claude Code (Claude Opus 5.5); I reviewed the changes and the test results. The commits carry an `Assisted-by:` trailer.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583739
base-commit: 2cfda0dd7f6a3838bddfe1681876c18cb77dfded
