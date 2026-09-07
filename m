From: "alvv-z" <alvv-z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nicotine-plus: set meta.mainProgram
Date: Mon, 07 Sep 2026 20:23:27 +0000
Message-ID: <561015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561015
X-GitHub-Login: alvv-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `meta.mainProgram = "nicotine"`.

`lib.getExe nicotine-plus` currently only resolves via the deprecated pname-fallback, which happens to work because of the `nicotine-plus -> nicotine` compat symlink created in postInstall. `nicotine` is the canonical binary (see `nicotine.1`); this makes it explicit and silences the getExe eval warning.

Tested on x86_64-linux: `nix build -f . nicotine-plus`, `result/bin/nicotine` runs.

CC @klntsky @amadaluzia

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561015
base-commit: 5e76f4bc7acca935e87849451c0f777fa20dcf6f
