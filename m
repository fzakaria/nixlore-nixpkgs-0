From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildDenoPackage: add first custom fetcher script
Date: Thu, 11 Sep 2025 14:54:27 +0000
Message-ID: <442056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442056
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is the first part of the [full buildDenoPackage PR](https://github.com/NixOS/nixpkgs/pull/419255).

Since this is the 3rd attempt to get the deno build helper merged and the 1st part, I call this `Season 3 Episode 1`.

### Content and goal of this PR

This does just contains:
- the documentation for maintainers
- the first fetcher script (lockfile transformer)
- the test for the first fetcher script

Not included but upcoming are:
- the other fetcher scripts
- the nix wrapper `fetchDenoDeps`
- the `buildDenoPackage` nix wrapper
- the e2e tests for `buildDenoPackage`
- the end-user documentation

This was done deliberately, to keep this PR focused.

### Changes compared to the last PR
As per request, I added tests for the individual fetcher scripts. There is a **readme for the tests** themselves.

Also, as requested, I overhauled the maintainer documentation to make sense from a maintainers perspective.
It explains both, the domain knowledge around fetching deno dependencies, and the architecture of the build helper.

### Notes for reviewers

**Read the readmes** before you read the code.

Also, keep in mind that this code was **written in the context of the full buildDenoPackage feature**, and after the fact, parts were removed to keep this PR focused. This means, some things will appear superfluous or unnecessarily factored out.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/442056
base-commit: 6743f3687e0ca62085977e8b6c1f21c568f990d3
