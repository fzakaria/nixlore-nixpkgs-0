From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Wed, 20 Aug 2025 18:20:01 +0000
Message-ID: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an effort to increase the reproducibility and auditability of nixpkgs, I've been looking into full-source bootstrapping of many of our compilers that are not currently fully bootstrapped. One of the notable outliars is go's toolchain, which is also very easy to bootstrap.

To build go 1.25, you only have two additional steps compared to currently: first, using gccgo, build 1.17. Then, build 1.20 with that. Then, build 1.22 with that. Then, build 1.25. Therefore, this is a fairly easy bootstrap compared to many other projects.

I also took the opportunity to refactor the build code to have a single generic build file, with each version getting its own file derived from that.

I'm not a go developer, but I do consider that this would be up to the standards of others in nixpkgs. I was also not able to do a nixpkgs-review run, as this targets staging and thus has a much much higher rebuild count, and my laptop could not handle it. However, I am confident in my changes. I do see that #433348 is open, which removes Go 1.23, and if that is merged before this one, I would be glad to remove it from my PR as well.

Also, i know there have been discussions about why from-source bootstraps are an issue, but my key point is that for nixos to truly claim reproducibility, we should be bootstrapping as much as we can. Go is a very easy target for this.

Edit: I have updated this to remove go 1.23, and to use the binary bootstrap on non-source bootstrap-supported platforms.

Additional information:
* The bootstrap chain theoretically grows infinitely. However, go is quick to build, and we only add a single version per year so this should theoretically not become unmanagable quickly. The bootstrap chain can also be shrunk if gccgo is updated to support later language features and versions that are required to build new versions.
* For instance, once go 1.26 is released, go 1.24 will be a necessary step in its bootstrap path.

Closes #277244

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/435345
base-commit: d243c7dd6a118d2e542228135fadcc4865bec1cb
