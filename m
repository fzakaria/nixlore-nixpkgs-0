From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hunk: 0.21.1 -> 0.22.0
Date: Sun, 27 Sep 2026 07:25:47 +0000
Message-ID: <567355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567355
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `hunk` from 0.21.1 to 0.22.0.

The automated bump failed in `postPatch` ([nixpkgs-update log](https://nixpkgs-update-logs.nix-community.org/hunk/2026-09-17.log)):
```text
substitute(): ERROR: file 'src/core/run/paths.ts' does not exist
```
Upstream [v0.22.0](https://github.com/modem-dev/hunk/releases/tag/v0.22.0) turned the repository into a Bun workspace (modem-dev/hunk#997). The app, its entry points and its shipped skills now live under `packages/hunk`. The root `skills/` directory only holds maintainer skills, which are not shipped.

Changes:

- Compile `packages/hunk/src/main.tsx` and `packages/hunk/src/highlightWorkerEntry.ts`, the same entry points as upstream's `scripts/build/build-bin.ts`.
- Install skills from `packages/hunk/skills/*` with `installSkill`.
- Drop the `substituteInPlace` patch on `paths.ts`. `hunk skill path` searches the directories above the executable for `skills/<name>/SKILL.md`, so a `$out/skills -> share/skills/hunk` symlink is enough and the sources stay unpatched. Upstream's own `nix/package.nix` uses the same `$out/skills` layout.
- Remove the duplicate `--version` check, which `versionCheckHook` already covers.
With these changes, routine version bumps only need the source and `node_modules` hash updates that `nixpkgs-update` already makes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567355
base-commit: a2ffba684fad985bece6855faba980088caadf21
