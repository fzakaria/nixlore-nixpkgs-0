From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] importNpmLock: workspace support
Date: Fri, 22 May 2026 07:30:40 +0000
Message-ID: <522939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522939
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds support for [npm workspaces](https://docs.npmjs.com/cli/v11/using-npm/workspaces) to `importNpmLock.buildNodeModules` and `importNpmLock.linkNodeModulesHook` so that the linked `node_modules` directory can be used when working on projects with workspaces. It consists of two parts:

1. When building the `node_modules` derivation (via `buildNodeModules`), we now also carry over all workspaces' `package.json` files. This has two effects:
    1. For every workspace, there will be a (relative) symlink which points to the workspace's source directory, allowing for inter-workspace dependencies.
    2. Programs provided by dependencies which are only declared in a workspace's `package.json` (i.e. not in the top-level `package.json`) will be symlinked in `node_modules/.bin` (mostly relevant for dev tooling)
2. When `node_modules` for a dev shell (via `linkNodeModulesHook`), we now preserve these relative workspace symlinks so that they point to the project's working directory rather than the nix store.

Hope it makes sense!

FTR: This is patch set 100% brain-coded :100: :brain: :smile:

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522939
base-commit: 81371ab13f98962d81d6d9917f9d442ae5b08bea
