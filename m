From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/45] fetchDenoDeps: init
Date: Mon, 20 Oct 2025 16:52:56 +0000
Message-ID: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:warning: **DON'T MERGE THIS BEFORE SQUASHING, THE COMMITS ARE DIRTY**

This PR implements a `fetchDenoDeps` build helper. It's the equivalent to [the fetchNpmDeps build helper](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage-fetchNpmDeps) for the deno ecosystem.

- Input: `deno.lock` file
- Output: derivation containing all dependencies from the `deno.lock` file, ready to be consumed by the deno CLI

### Context and history of this PR

This PR is the first part of the [full buildDenoPackage PR](https://github.com/NixOS/nixpkgs/pull/419255).

The full PR has been split due to its immense size.

Since this is the 4th attempt to get the deno build helper merged and the 1st part, I call this `Season 4 Episode 1`.

The [predecessor of this PR](https://github.com/NixOS/nixpkgs/pull/442056) (S3E1) was not a good partitioning of the full PR.

### Content and goal of this PR

This PR contains:
- the documentation for maintainers (1k loc)
- the `fetch-deno-deps` scripts (1.4k loc)
- the spec tests for each `fetch-deno-deps` script (2.4k loc)
- the e2e tests for the `fetch-deno-deps` scripts
- the nix wrapper `fetchDenoDeps` for the `fetch-deno-deps` scripts
- (the rest of the 6.5k loc are mostly lock files and some other misc files)

Later a second PR will follow which contains:
- the `buildDenoPackage` build scripts
- the `buildDenoPackage` nix wrapper
- the e2e tests for `buildDenoPackage`
- the end-user documentation

### Notes for reviewers

:warning: **READ THE READMEs** before you read the code, else you will be missing context and won't understand much.

Also, keep in mind that this code was **written in the context of the full buildDenoPackage feature**, and after the fact, parts were removed to keep this PR focused. This means, some things could appear superfluous or unnecessarily factored out.

I keep the latest version of the full code on a separate [branch](https://github.com/aMOPel/nixpkgs/tree/feat/buildDenoPackage-fourth). You can have a look there, too, if you are missing context.

You can run the tests with:
```sh
nix-build . -A tests.build-deno-package.fetchDenoDeps-e2e-tests.just-jsr-linux
nix-build . -A tests.build-deno-package.fetchDenoDeps-e2e-tests.with-https-linux
nix-build . -A tests.build-deno-package.fetchDenoDeps-e2e-tests.with-https-and-npm-linux
nix-build . -A tests.build-deno-package.fetchDenoDeps-integration-tests
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/453904
base-commit: 77bfd99d4f8e597c1ee7388dc259fb5c72bb5c30
