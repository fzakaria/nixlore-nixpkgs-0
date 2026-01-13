From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llm.tests: fix the eval
Date: Tue, 13 Jan 2026 21:42:52 +0000
Message-ID: <479832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479832
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `llm.tests` fails the eval on `master` as:

    $ nix build --no-link -f. llm.tests
    error:
       … in the right operand of the update (//) operator
         at lib/attrsets.nix:1619:60:
         1618|           # The invariant is satisfied because each half will have at least 1 element
         1619|           binaryMerge start (start + (end - start) / 2) // binaryMerge (start + (end - start) / 2) end
             |                                                            ^
         1620|         else

       … in the left operand of the update (//) operator
         at lib/attrsets.nix:1619:11:
         1618|           # The invariant is satisfied because each half will have at least 1 element
         1619|           binaryMerge start (start + (end - start) / 2) // binaryMerge (start + (end - start) / 2) end
             |           ^
         1620|         else

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'tests' missing
       at pkgs/development/python-modules/llm/default.nix:262:46:
          261|       # include tests for all the plugins
          262|       tests = lib.mergeAttrsList (map (name: python.pkgs.${name}.tests) withPluginsArgNames);
             |                                              ^
          263|     };

It happens because `python.pkgs.llm-lmstudio.tests` attribute does not exist. THe change adds a fallback for packages without tests attributes.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479832
base-commit: d87fdb683005b70fa6c25f100167e41be5486aed
