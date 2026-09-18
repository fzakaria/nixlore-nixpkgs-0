From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [26.05] wgnord: 0.2.1 -> 0.2.2
Date: Fri, 18 Sep 2026 02:47:02 +0000
Message-ID: <564417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564417
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #562767 to `release-26.05`, superseding the bot-created #564414.

The bot backport failed evaluation with `undefined variable 'novalkun'` because `release-26.05`'s `maintainers/maintainer-list.nix` does not contain `novalkun` yet. This branch therefore also backports the maintainer-list addition from #562592, which is required by the `maintainers = with lib.maintainers; [ novalkun ];` change.

Both commits are cherry-picked with `-x`:
- `maintainers: add novalkun` — cherry picked from 7330cd249109de718627395c2afa5db11627a897
- `wgnord: 0.2.1 -> 0.2.2` — cherry picked from 0d761b20d3d2b3b0470e8a41ca47a2d7c52b959f

The resulting `pkgs/by-name/wg/wgnord/package.nix` is identical to `master`. Local evaluation on this branch:
- `lib.maintainers.novalkun.name` → `novalkun`
- `wgnord.version` → `0.2.2`

This is a patch-version update with fixes, acceptable for the release per CONTRIBUTING.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564417
base-commit: d0ef68bc7f1aa0ad1b4088a6592c2c95dcfb0d0a
