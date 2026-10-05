From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Mon, 05 Oct 2026 16:31:12 +0000
Message-ID: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our C wrappers are a disaster.
- they attempt to do env filtering (a fools errand)
- they are written against static musl
  - supposedly more secure
  - pulls a bunch of musl stuff into the default system closure
  - musl got its last release in march, before that in 2024, which does not invoke confidence
- capability wrappers do not propagate `AT_SECURE`
- capability wrappers lift all capabilities into ambient set
  - this makes further execs more privileged than programs may expect
- the wrapper code was C mostly written in 2016 with little review since

We can do better. We don't actually need C wrappers at all. Rather, we can just build an overlayfs to reuse nix store paths as targets, but apply dedicated metadata (suid/sgid/caps) via overlayfs. It isn't even too hard to retrofit overlayfs into the existing machinery. Instead of writing a wrapper binary directly, write an empty file and apply the metadata, then use that in a metacopy overlayfs to make it work.

This should alleviate a good chunk of the security concerns, while not running into the limitations i ran into trying to go one step further and build the metadata as erofs.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570566
base-commit: 75b3e5a729e57f40a76e8ad82b750659dd94023e
