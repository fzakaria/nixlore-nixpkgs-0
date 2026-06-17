From: "wjohnsto" <wjohnsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] keylights: init at 0.1.0
Date: Wed, 17 Jun 2026 21:50:30 +0000
Message-ID: <532792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532792
X-GitHub-Login: wjohnsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `keylights` at 0.1.0.

`keylights` is a daemonless, script-friendly Rust CLI for discovering, adopting, grouping, and controlling Elgato Key Light devices on a local network.

Homepage: https://codeberg.org/wjohnsto/keylights

Also add `wjohnsto` as a nixpkgs maintainer.

Automation disclosure: this PR was prepared with assistance from OpenAI gpt-5.5. I reviewed the changes and verified them locally.

## Things done

- Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] x86_64-darwin
    - [ ] aarch64-darwin
- Tested, as applicable:
    - [ ] [NixOS tests] in [nixos/tests].
    - [x] [Package tests] at `passthru.tests`.
    - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Validation run:

```sh
nix-build -A keylights
nix-build -A keylights.tests.version
nix-build lib/tests/maintainers.nix
nix shell nixpkgs#nixfmt -c nixfmt --check pkgs/by-name/ke/keylights/package.nix maintainers/maintainer-list.nix
nix shell nixpkgs#nixpkgs-review -c nixpkgs-review rev HEAD --run 'keylights --version'
```

nixpkgs-review result:

```sh
1 package added:
keylights (init at 0.1.0)

1 package built:
keylights
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532792
base-commit: 00a00fece095712369070793b0cfbcfbef354e31
