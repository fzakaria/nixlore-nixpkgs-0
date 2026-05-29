From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.python-fontconfig: fix build issue with dejavu
Date: Fri, 29 May 2026 07:43:58 +0000
Message-ID: <525462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525462
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for: https://github.com/NixOS/nixpkgs/issues/525135

One of the tests expects dejavu normal font but was getting the bold version, thus failing.   The tests expect fonts[0] to be the regular-weight DejaVu Serif, but when all variants are available DejaVuSerif-Bold.ttf sorts before DejaVuSerif.ttf, returning the bold variant first. Expose only the regular file so the query is unambiguous.

since python3Packages.python-fontconfig is without maintainers, maybe previous contributors could have a look at the fix? @ethancedwards8 
or fontconfig maintainer? @jtojnar 

Assisted by: copilot

- Built on platform:
  - [ x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525462
base-commit: 24c75e99f2a1196dac0902151fee42cabe9a930d
