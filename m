From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .gitattributes: update lock file attributes
Date: Fri, 01 May 2026 11:08:50 +0000
Message-ID: <515379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515379
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Mark additional lock files as generated (Rust, Ruby, PHP, and others).
- Remove node-packages.nix as it isn't used in Nixpkgs anymore.

See [the Github docs](https://docs.github.com/en/repositories/working-with-files/managing-files/customizing-how-changed-files-appear-on-github) regarding `linguist-generated`. This is purely an aesthetic change that should automatically collapse these files when reviewing.

### Lock file usage stats in nixpkgs
The additional included lock files were partially selected based on those mentioned in #327064. Additionally, I created a short script to check how widespread certain files are used (and for generic names like deps.json, how they're mostly used).

#### Script
```bash
#!/usr/bin/env bash

set -x

fd deps.json | wc -l
fd deps.toml | wc -l
fd deps.nix | wc -l
fd node-packages.nix | wc -l
fd gemset.nix | wc -l
fd Gemfile.lock | wc -l
fd composer.lock | wc -l
fd package-lock.json | wc -l
fd yarn.nix | wc -l
fd yarn.lock | wc -l
fd Cargo.lock | wc -l
```
#### Example output
```
+ fd deps.json
+ wc -l
214
+ fd deps.toml
+ wc -l
2
+ fd deps.nix
+ wc -l
40
+ fd node-packages.nix
+ wc -l
0
+ fd gemset.nix
+ wc -l
139
+ fd Gemfile.lock
+ wc -l
134
+ fd composer.lock
+ wc -l
13
+ fd package-lock.json
+ wc -l
36
+ fd yarn.nix
+ wc -l
2
+ fd yarn.lock
+ wc -l
5
+ wc -l
+ fd Cargo.lock
102
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/515379
base-commit: a547c278f8cd0a13181243f948a751c439e80b76
