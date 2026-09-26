From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] herdr: install per-agent integration assets into share/herdr/integrations
Date: Sat, 26 Sep 2026 04:44:44 +0000
Message-ID: <567056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567056
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

herdr ships declarative agent-state integrations: a hook/plugin file per agent plus a registration entry in that agent's config. The sources live at `src/integration/assets/` upstream and are embedded in the `herdr` binary — `herdr integration install <agent>` copies one into `~/.claude/…`, `~/.codex/…`, `~/.cursor/…` and so on.

That imperative flow is currently the *only* one the package offers, which is a problem for declaratively-managed setups (home-manager, NixOS): the generated hook cannot be a read-only store symlink, so the user either keeps a mutable file Nix doesn't own or re-runs `herdr integration install` after every herdr upgrade — and silently drifts otherwise.

### Change

`postInstall` now exports the asset tree next to the shell completions:
```nix
install -d "$out/share/herdr"
cp -r src/integration/assets "$out/share/herdr/integrations"
find "$out/share/herdr/integrations" -name '*.test.ts' -delete
```
so `pkgs.herdr` exposes `${herdr}/share/herdr/integrations/<agent>/…`. `herdr integration status` follows symlinks and parses the `HERDR_INTEGRATION_VERSION` marker out of the linked file, so a linked integration still reports as `current` and stays version-coupled to the package rather than to a copied file.

`*.test.ts` files are dropped because they are not runtime assets. This does not interact with the `installAgentSkills` hook in `nativeBuildInputs`, which installs into `$out/share/skills/`.

One subtlety worth noting for review: the copy deliberately uses the relative `src/integration/assets` (the unpacked, `u+w` build tree) and **not** `${finalAttrs.src}`. Copying from the store path yields read-only directories, which makes the following `find -delete` fail with `Permission denied` — I hit exactly that while testing this.

This mirrors the identical step in numtide/llm-agents.nix's herdr recipe. I verified the resulting `share/herdr/integrations` tree is `diff -rq`-identical to theirs, so a downstream configuration can use either package interchangeably.

### AI/automation disclosure

Drafted with Pi (`deepseek-v4.1-flash`) as a coding assistant; disclosed in the commit via an `Assisted-by:` trailer. I reviewed the diff, built and ran it locally, and verified the exported tree as described below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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

### Verification (rebased onto current master, herdr 0.9.5)

- `share/herdr/integrations` contains all 18 agent directories, with no `*.test.ts` remaining
- `diff -rq` against `numtide/llm-agents.nix`'s exported tree: identical
- the patched `herdr` binary still runs (`herdr --version`, and `herdr integration install cursor` writes the expected `herdr-agent-state.sh` + `hooks.json`)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567056
base-commit: 60d91ae022dfee8ebad6a85d4bea363446353813
