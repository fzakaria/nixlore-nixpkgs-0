From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] karakeep: use substituteInPlace for cache behavior
Date: Wed, 18 Mar 2026 01:41:57 +0000
Message-ID: <500893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500893
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR changes how we patch caching behavior in nextjs's image optimizer to match nextjs-ollama-llm-ui (see https://github.com/NixOS/nixpkgs/pull/366977). This replaces the current use of a patch file introduced in https://github.com/NixOS/nixpkgs/pull/416531.

Additional Background: The image optimizer in Nextjs uses a non-configurable path for caching, which is set relative to where code is stored. This makes caching impossible in nix without hacks, since this path will inevitably be in the nix store. When Karakeep was first introduced in https://github.com/NixOS/nixpkgs/pull/374312 the broken cache functionality was noted (it still works with a broken cache). To fix, we need to patch transpiled Nextjs source code, which we started doing in https://github.com/NixOS/nixpkgs/pull/416531 (which also modifies the nixos module to take advantage of this). Since the code we are patching is transpiled the use of a patch file has proven brittle, and we've already needed to change it once.

I have some confidence in nextjs-ollama-llm-ui's approach since the relevant code has been unchanged there for over a year.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500893
base-commit: be29174967dfb7a9205386cb0149c88fd72a9cba
