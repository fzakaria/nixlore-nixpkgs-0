From: "snifexx" <snifexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hare: 0.26.0.1 -> 0.26.3; harec: 0.26.0 -> 0.26.3
Date: Thu, 03 Dec 2026 08:48:56 +0000
Message-ID: <596992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596992
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a simple version update for harec and hare. In the case of hare I also updated a patch accordingly. Nothing too fancy, but...

I will keep the PR as draft since it "breaks" a lot of packages depending on hare 0.26.0.1. Since some are not my domain I could make them broken with meta.broken = true, but decided against it since some of the binaries could be patched, or maybe the maintainers of those packages/binary will upgrade the source code on their repo. After all, hare 0.26.3 just came out. I also could just go round and apply patches, but having patches for packages that work perfectly fine with older versions of hare seems... redundant. Either such packages should be updated in their original repos to support newer versions of hare or they should be able to work with an old pinned version of hare, so keeping it as a draft seemed the best thing to do.

Regarding this I have a question: why do we not have pinned version of the hare compiler / toolchained pinned to their version? (like hare0.26.03) Isn't having different packages for each version precisely for this? Since it's a compiler, almost any change is a breaking one, especially for a languge that often changes/adds features. What should we do? What is your opinion on this? A binary like [treecat](https://github.com/NixOS/nixpkgs/tree/nixos-26.05/pkgs/by-name/tr/treecat) is pretty much finished and working. People should just be able to downlod the binary and have it compile with whatever pinned version of hare the package is intended to be compiled with, having it be upgraded to follow the latest hare compiler is probably useless work... right?

Also note: because of this I haven't run package tests with passthru.tests, but just building the packages (hare and harec) works fine.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596992
base-commit: 9a42285c33efb6fb8e0bd8296f729ef16c53fce6
