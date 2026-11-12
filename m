From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mame-tools: move to by-name to avoid needless review requests
Date: Thu, 12 Nov 2026 22:58:06 +0000
Message-ID: <587414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587414
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks to #516896, a bunch of mass-rebuilds that touch all-packages.nix review-request the maintainers of mame-tools. amongst my own prs, ive seen #561937, #565552, every minor (not patch) rust upgrade, and several other ones that i do not remember off the top of my head. the `git-doc` maintainers, who also suffered from this, moved to by-name in #567404 (unrelatedly; it just happened to fix the problem). im proposing effectively the same solution here.

while this would probably benefit from a more systematic solution (e.g. one that fixes this for all of pkgs/top-level, like referenced in that issue), i selfishly would like a fix and so am proposing this at the moment. i find it a little bit confusing every time folks who seem unrelated to the pr get review requested, and have to relookup the issue/affected packages to try to figure it out. i assume this would help make the mame-tools' maintainers github notifications/review requests a little more useful, too.

the derivation is written this way to preserve the overriding behavior where one can write `nix-build -E 'let pkgs = import ./. {}; in pkgs.mame-tools.override { zlib = pkgs.zlib-ng; }'` and have it work. if that's not wanted, this can be simplified to:
```nix
{ lib, mame }:
lib.addMetaAttrs {
  description = mame.meta.description + " (tools only)";
} (lib.getOutput "tools" mame)
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587414
base-commit: 3dc7ecd94e6bd1af31550b15e54f938a9712020a
