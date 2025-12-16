From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.vegafusion: init at 2.0.3
Date: Tue, 16 Dec 2025 22:10:14 +0000
Message-ID: <471473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471473
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Added the Python package `vegafusion`. I executed `nix-build . -A python3Packages.vegafusion` and confirmed it worked correctly and tested it by using in a Jupyter notebook.

I added all the [runtime dependencies](https://github.com/vega/vegafusion/blob/41030050e5130564788bbb6ce22b92430bb9849c/pixi.toml#L149:L159) of the project.
Additionally, I added `arro3-core` because without it I would get this error message:
```
> Executing pythonRuntimeDepsCheck
> Checking runtime dependencies for vegafusion-2.0.3-cp39-abi3-linux_x86_64.whl
>   - arro3-core not installed
```
I tried to enable the tests but unfortunately most of them require network access to fetch data from `vega-datasets` (e.g. https://github.com/vega/vegafusion/blob/41030050e5130564788bbb6ce22b92430bb9849c/vegafusion-python/tests/altair_mocks/interactive/casestudy-airport_connections/mock.py#L6:L8).
Other tests use Selenium's Chromium webdriver and I am not sure how to get it to work.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/471473
base-commit: 9232346b34349d79b292ebd85da298a2ee7c0858
