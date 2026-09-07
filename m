From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] e2b: init at 2.18.2
Date: Mon, 07 Sep 2026 18:55:06 +0000
Message-ID: <560988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560988
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [E2B](https://e2b.dev) command-line interface (the [`@e2b/cli`](https://www.npmjs.com/package/@e2b/cli) npm package) as top-level `e2b`. It creates sandbox templates from Dockerfiles and manages running sandboxes; the Python SDK is already packaged as `python3Packages.e2b` (#546306).

The package is a pnpm source build from the monorepo tag `@e2b/cli@2.18.2` (`pnpmWorkspaces = [ "@e2b/cli..." ]`, since the CLI bundles the `e2b` SDK from the same workspace). It installs with `pnpm deploy` into a hoisted `node_modules`, because the bundled SDK imports `undici` at runtime by name and expects the flat layout npm produces.

The wrapper sets `NO_UPDATE_NOTIFIER=1`, which this release honors (e2b-dev/e2b#1837, mine) to silence the npm update notifier. `nix-update-script` is configured with a version regex because the repository tags several packages.

I am the upstream maintainer of this CLI and of `python3Packages.e2b`.

**Automation disclosure:** the derivation was written with Claude Code (Claude Fable 5.1), as noted in the commit trailer; I reviewed and tested the result. This PR summary was also drafted with the same tool. Left as a draft until I have finished my own review.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (also with `--option sandbox true`; `nix-build --check` passes, output is reproducible)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (`e2b --version`, `e2b --help`, and `e2b template list` / `e2b sandbox list` against the live API; `versionCheckHook` runs at build time)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/560988
base-commit: 04d294a46080bab12cb340e8a1d7f8283768b91b
