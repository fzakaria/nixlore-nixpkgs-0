From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] emacsPackages.manualPackages: update on 2025-12-06
Date: Sat, 06 Dec 2025 11:27:48 +0000
Message-ID: <468382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of these were pretty outdated, so I updated them here.

Performed with:
```sh
nix-shell maintainers/scripts/update.nix --argstr path emacsPackages.manualPackages --argstr commit true --argstr keep-going true
```
Manual interventions:
- separate commits:
  - ~~`codeium` couldn't update due to not reusing `version` in `src.tag`~~
  - `wat-mode` just had weird problems with `unstableGitUpdater`
- amends (moved to the end):
  - original patches for ~~`codeium` and~~ `notdeft` didn't apply

## Testing
### wat-mode
kinda self-explanatory
https://github.com/user-attachments/assets/edd8cbbb-98a1-45ad-9622-ae6ced82c49c

### git-undo
`git-undo-browse` output (tbh, i have no idea what to do with this, but it outputs something)
https://github.com/user-attachments/assets/6d00545a-3fe6-4c45-b60d-fd60d2a86364

### notdeft
```
$ tree ~/.deft
/home/acid/.deft
├── test1.org # contains `#+title: Oi there, mates`
├── test2.org
└── test5.org
```
https://github.com/user-attachments/assets/e33451fd-ecf5-481e-8bec-93c945cccbc2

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (why tf does CI report 0 rebuilds??)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468382
base-commit: eac9df23c4c4cbd44cbdef40eb005f7223cd0dd9
