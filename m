From: "barrulus" <barrulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fantasy-map-generator: init at 1.154.0
Date: Thu, 10 Sep 2026 08:00:33 +0000
Message-ID: <561835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561835
X-GitHub-Login: barrulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Azgaar's Fantasy Map Generator](https://github.com/Azgaar/Fantasy-Map-Generator), a procedural fantasy map generator and editor, as its Electron desktop app. Upstream has shipped the desktop build and a Nix flake since 1.150.0; this packages version 1.154.0 from upstream tag `v1.154.0`. Rebased onto current nixpkgs master (2026-10-10).

Packaging notes:

- `npm run electron build` typechecks and bundles the main and renderer processes into `dist-electron/`. It deliberately stops short of electron-builder, which downloads prebuilt binaries, so nixpkgs' `electron_43` (the version pinned in upstream's `package.json`) is wrapped over that output instead.
- `--ignore-scripts` because `prepare` installs git hooks, electron's postinstall fetches a browser that is never used, and electron-winstaller is Windows-only.
- Linux only: the wrapper starts a bare Electron, which is not a macOS `.app` bundle. Upstream provides a dmg for macOS.
- The source tag follows `v${version}`; the package, source and changelog all point to 1.154.0.
- Updates use `nix-update-script`.

I am the upstream contributor who wrote the desktop build's Nix flake, and I'll maintain this.

Disclosure per the automation/AI policy: the initial package expression, commit messages and summary were drafted with Claude Code (Claude Fable 5.1) and reviewed by me. The version updates, rebase and revised summary were prepared with Codex (GPT-6); the commits carry `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (new package, no dependents)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. Built 1.154.0 with `nix-build -A fantasy-map-generator --no-out-link`. Launched the packaged binary on Wayland and used a Codex-generated Node.js CDP smoke-check script to assert that `pack.cells`, `pack.burgs`, and `pack.states` are populated and capture a screenshot. The app reports 1.154.0, matching the upstream `v1.154.0` tag. `nixfmt --check` and `git diff --check` also pass.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561835
base-commit: ca1659429c950a11a565b5764e37a1b704e17ec8
