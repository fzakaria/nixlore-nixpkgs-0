From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tdarr: init at 2.58.02
Date: Wed, 11 Feb 2026 11:40:36 +0000
Message-ID: <489388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following a bunch of testing and development in https://github.com/NixOS/nixpkgs/pull/482166, I determined that that PR had far exceeded the scope of what a nixpkgs PR should be. On top of that, I made a decision to split the original package up into two sub packages that can be called individually as `pkgs.tdarr.node` and `pkgs.tdarr-server`. They can also both be installed together with the meta package `pkgs.tdarr`. On top of this I have also included a scope to allow for the packages to be installed from the `tdarrPackages` scope. It's my first time attempting to make a scoped package set like this, but due to the nature of Tdarr I felt I should give it an attempt.

Like the previous version, there is setup for the package to be used on all architectures, I just have no way to actually test it. Both packages also have custom update scripts to allow for much much easier maintenance of so many different binaries. Another improvement, is that since these are now separate derivations, I was able to simplify how sources were pulled and extracted. This makes it far easier for versions and sources to be over-written using overlays, and I hope follows nix conventions much better. Overall this is a much more maintainable version of this piece of software.

I have the module primed and ready to go with a PR immediately after this one gets accepted.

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
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489388
base-commit: 1ed5f2081dcd807ecb10a7f4d1813e33f94d5156
