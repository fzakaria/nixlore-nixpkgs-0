From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-webui: patch imports for langchain v1
Date: Thu, 20 Nov 2025 19:25:24 +0000
Message-ID: <463538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463538
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

open-webui currently crashes at startup due to [import errors](https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3555225122). This is because the `langchain-*` packages that we package have recently been updated to their LangChain v1-compatible versions (typically 1.x or 0.4.x; see #455030, #461021). The corresponding changes in the LangChain ecosystem require consumers to update their imports in some cases. open-webui is affected by this because upstream [still pins the old versions `langchain==0.3.27` and `langchain-community==0.3.29`](https://github.com/open-webui/open-webui/blob/v0.6.36/pyproject.toml#L57C1-L58C35) and imports some of the moved members.

This PR patches the affected `langchain_*` imports of open-webui to make them compatible with the newer (v1) generation of LangChain dependencies (that we package).

The crash at startup can be reproduced by building/running `open-webui.passthru.tests` (or the equivalent `nixosTests.open-webui`).

If you are a regular user of this package, I'd highly appreciate if you could test that this doesn't break any important functionality.

cc @sarahec

Fixes https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3555225122

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/463538
base-commit: a1621a64af716b29e8065354defd3a938dafa623
