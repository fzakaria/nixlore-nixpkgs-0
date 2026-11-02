From: "ismailkattakath" <ismailkattakath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] acpx: init at 0.21.1
Date: Mon, 02 Nov 2026 20:24:25 +0000
Message-ID: <582394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582394
X-GitHub-Login: ismailkattakath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [acpx](https://github.com/openclaw/acpx), a headless CLI client for the [Agent Client Protocol](https://agentclientprotocol.com/) (ACP) that drives coding agents without an editor. It comes from the same upstream org as `mcporter` and `openclaw`.

Notes for reviewers:
- **pnpm:** `pnpm_11` and `fetcherVersion = 5`, matching upstream's `packageManager` (pnpm 11.x). The pnpm deps hash was rebuilt on aarch64-linux with `--check` and matches.
- **Install:** follows `mcporter`: `pnpm prune --prod` plus `npmInstallHook`. `npmPackFlags = [ "--ignore-scripts" ]` is set because upstream's `prepack` re-runs tsdown, a devDependency that is already pruned.
- **Closure:** the `bare-*` prebuilds from tar-stream are removed in `postInstall`. They load only under the Bare runtime and ship addons for every OS.
- **Platforms:** the `@openclaw/fs-safe` native addon is optional. With it removed, the CLI still runs `--version`, `config show` and the runtime import, so `meta.platforms` is left at the default.
- **Tests:** there is no `passthru.tests`, because upstream's suite needs devDependencies and live agents.

AI disclosure: this package and PR were prepared with LLM assistance, and both commits carry an `Assisted-by:` trailer. I'm reviewing it myself before marking it ready, so it is opened as a draft until then.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582394
base-commit: 2c2a25b34f09bfc107bd9456c6bf380d38b68e26
