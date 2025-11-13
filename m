From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Thu, 13 Nov 2025 22:43:18 +0000
Message-ID: <461391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address problem of slow `amazon-ion` package due to miss of C extension module ([link claiming 60x speedup vs pure implementation](https://github.com/amazon-ion/ion-python/blob/master/C_EXTENSION.md#performance-improvement)).

See https://github.com/NixOS/nixpkgs/issues/461284

* Why ion-c v1.1.2? Why not v1.1.4 that already includes [46aebb0](https://github.com/amazon-ion/ion-c/commit/46aebb0b650a4cf61425ef1a8e78e2443023e853) patch?
  Latest release of [ion-python/amazon-ion](https://github.com/amazon-ion/ion-python/tree/v0.13.0) at the moment is 0.13.0 where submodule is pointing to [commit of ion-c with version 1.1.2](https://github.com/amazon-ion/ion-c/blob/6d4de4150fe162dde3fad55cefee8d3ec64fb974/CMakeLists.txt#L3).

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage] ².
- [X] Tested basic functionality of all binary files, usually in `./result/bin/` ¹.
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
¹ Tested effect with next commands
```bash
nix build --print-build-logs '.#python3Packages.amazon-ion'
nix develop '.#python3Packages.amazon-ion'
cd result/lib/python3*/site-packages
python3
```
*(changed folder so `python` will load modulers relative to built `site-packages` folder where `amazon` package/module resides)*
```console
>>> import amazon.ion.simpleion
>>> amazon.ion.simpleion.c_ext
True
```
```bash
python -c 'import amazon.ion.simpleion as ion; print(ion.__IS_C_EXTENSION_SUPPORTED)'
```
```python
True
```
---
² part of the output of `nixpkgs-review rev --print-result 4b6dea07` (`pr` fails with `urllib.error.HTTPError: HTTP Error 401: Unauthorized`)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `4b6dea07193748d86a1a2ff889e9f6bc0c0e8e37`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.amazon-ion
- python312Packages.amazon-ion.dist
- python312Packages.kestra
- python312Packages.kestra.dist
- python313Packages.amazon-ion
- python313Packages.amazon-ion.dist
- python313Packages.kestra
- python313Packages.kestra.dist

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461391
base-commit: f1c2c158ad147f2616ee4494c42a7c2a486a58a9
