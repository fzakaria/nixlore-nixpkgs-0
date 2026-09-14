From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: fix npm workspace run-script binary resolution
Date: Mon, 14 Sep 2026 04:56:36 +0000
Message-ID: <563091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563091
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`node-npm-build-npm-package-logic.patch` moved the whole ambient `PATH` to the front of the run-script `PATH` (ahead of `binPaths` and every ancestor `node_modules/.bin`) when `NIX_NODEJS_BUILDNPMPACKAGE` is set. In a nested `npm run --workspace <ws>`, the ambient `PATH` is the parent script's already-assembled `PATH`, which contains the parent's `node_modules/.bin` — so workspace scripts resolved binaries from the parent instead of their own `node_modules/.bin` (e.g. a root `vite@5` shadowing a `ui/` workspace's `vite@7`).

This keeps the patch's original intent — the bundled `node-gyp` winning over any dependency copy — by prepending only `nodeGypPath`, while `PATH` returns to npm's original trailing position, restoring npm's ordering of `binPaths` and ancestor `.bin` directories ahead of the ambient `PATH`.

Note: mass-rebuild PR (touches the nodejs npm patch), hence targeting `staging` per CONTRIBUTING.

Fixes #563090

### Testing

- Patch apply verified: `patch -p1 --dry-run` against the vendored `deps/npm` tree of a Node.js 24.19.0 source checkout succeeds, and the resulting `set-path.js` is byte-identical to the file used in the behavioral test below. The same reverse-then-forward apply check also succeeds against the vendored npm of nodejs 22 (npm 10.9.8) and nodejs 26 (npm 11.19.0).
- Behavioral MRE (from the issue; npm workspaces root + workspace with `semver@5`/`semver@7`, parent script calling `npm run --workspace`):
  - with the current patch + `NIX_NODEJS_BUILDNPMPACKAGE=1`: the binary resolves from the ambient `PATH` (wrong);
  - with this patch: it resolves from the workspace's `node_modules/.bin` (matches vanilla npm);
  - without `NIX_NODEJS_BUILDNPMPACKAGE` set: behavior is unchanged (vanilla path untouched).
- `node-gyp` precedence preserved: invoking the patched `set-path.js` directly with `node -e` (require it, call it as `setPATH(projectPath, binPaths, { PATH })`, split the returned `PATH`) still yields the `node-gyp-bin` shim directory bundled with `@npmcli/run-script` as the first `PATH` entry when `NIX_NODEJS_BUILDNPMPACKAGE=1`.
- Real-world package: `buildNpmPackage` of a workspaces project (root `vite@5`, `ui/` workspace `vite@7`) now builds its workspace UI with the stock upstream build chain.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
  (behavioral MRE + patch-apply verification as described above; full nodejs rebuild left to Hydra)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. (disclosed via `Assisted-by:` commit trailer and below)

---

Prepared with AI assistance (OpenCode agent, GLM-5.3); I have run and verified all the testing described above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563091
base-commit: 1582e309936e24a0b56e8a05c7b2648f68c6438c
