From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] happier: init at 0.2.1
Date: Thu, 07 May 2026 08:54:45 +0000
Message-ID: <517600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517600
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Happier packages and a NixOS module for the Happier relay server.

Happier is a mobile/web client for coding agents such as Claude Code and Codex:
https://github.com/happier-dev/happier

This PR adds:

- `happier` CLI at 0.2.1
- `happier-server` relay server at 0.2.0
- `services.happier-server` NixOS module using systemd credentials for `HANDY_MASTER_SECRET`
- a NixOS VM test that checks service startup and SQLite migration state

The upstream binary releases are Bun standalone executables, so the derivations keep `dontStrip = true` and declare `sourceProvenance = [ binaryNativeCode ]`.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Validation run:

- `git fetch origin master --prune`
- `npm view @happier-dev/cli version dist-tags --json`
- `npm view @happier-dev/relay-server version dist-tags --json`
- `gh search prs --repo NixOS/nixpkgs 'happier-dev OR "happier-server" OR "@happier-dev"' --limit 20 --json number,title,state,url,author`
- `nix run nixpkgs#nixfmt -- pkgs/by-name/ha/happier/package.nix pkgs/by-name/ha/happier-server/package.nix nixos/modules/services/networking/happier-server.nix nixos/modules/module-list.nix nixos/tests/all-tests.nix nixos/tests/happier-server.nix`
- `git diff --check -- pkgs/by-name/ha/happier/package.nix pkgs/by-name/ha/happier-server/package.nix nixos/modules/services/networking/happier-server.nix nixos/modules/module-list.nix nixos/tests/all-tests.nix nixos/tests/happier-server.nix`
- `nix-build -A happier --no-out-link`
- `nix-build -A happier-server --no-out-link`
- `nix-instantiate --eval --strict -E 'let pkgs = import ./. {}; in { happier = pkgs.happier.meta.mainProgram; server = pkgs.happier-server.meta.mainProgram; test = pkgs.nixosTests.happier-server.name; }'`
- `happier --help`
- `happier-server` smoke test with SQLite auto-migration, confirming startup on configured `PORT` and `_prisma_migrations` table creation

The full VM test was not run locally because it attempted to build a fresh kernel on this machine.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517600
base-commit: 26f079d4265d403f27f164336c7e20d774d91393
