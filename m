From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Julia.withPackages improvements
Date: Wed, 13 Aug 2025 09:37:00 +0000
Message-ID: <433332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433332
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR resolves some longstanding issues with how `julia.withPackages` handles weak dependencies. Previously, we resolved all weak dependencies and installed them by default. This turned out to be a bad idea, because it is usually unnecessary and because in some cases, the full set of weak dependencies contains transitive dependency conflicts that keep a package from resolving! This started happening even with common packages like "Plots."

Instead, we adopt a new strategy. We resolve only the packages the user asked for, and then generate a `Manifest.toml` with all the desired versions fixed. Then, at the depot-building step, we no longer call `Pkg.add()` as we did in the past. Instead, we can just call `Pkg.instantiate()` with the given `Manifest.toml`, which avoids the need for a second resolve step (a potential source of failure in the past).

This design also moves us toward a world where a user can provide other inputs to `julia.withPackages`, such as a `Project.toml`/`Manifest.toml` combo or a set of package names with version constraints, which are features that have been requested in the past.

This PR also does a few other things:

* Bump the Julia General registry to the latest version
* Improve the test parallelism, add some logging and add a case.
* Fix the internal `addPackagesToPython`, which had gotten broken at some point.
* Some misc work to address unusual package compilation failures. For example, a lot of Julia artifacts seem to expect `libquadmath.so` to be available, so we add `gcc.cc.lib` to the artifact fixup stage by default.

With all these changes, we have a **100% success rate** for building and importing the top 1000 most popular Julia packages with both Julia 1.10 and 1.11. (Not counting a single package called `NNlibCUDA`, which fails even with normal Julia due to version constraints.)

CC @LEXUGE and @b-rodrigues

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/433332
base-commit: 21c4ea195f7ba00d2211379cd8af83bf242a638c
