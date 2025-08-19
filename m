From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] {gcc9,gcc10,gcc11,gcc12}: drop
Date: Tue, 19 Aug 2025 14:37:05 +0000
Message-ID: <435019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435019
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These compilers have reached end‐of‐life upstream, require patching, derivation complexity, and maintenance burden (latest example: https://github.com/NixOS/nixpkgs/pull/432060) to keep working, and after https://github.com/NixOS/nixpkgs/pull/434139, https://github.com/NixOS/nixpkgs/pull/434553, and https://github.com/NixOS/nixpkgs/pull/434827, the handful of packages here are the only ones remaining that still require these unmaintained compilers and that I could not get to build with newer ones.

I expect current versions of ArangoDB can probably build with more recent compilers, if someone picks up maintenance for the package. ~~The three games using GDC could be restored if someone works out a bootstrapping story for GDC or gets them to build with another D compiler, as detailed in the commit messages.~~ Obliv‐C and COLLADA2GLTF would require patching work that wasn’t obvious to me within an hour or so’s timebox, or their upstreams to become active again. The hardened Linux 5.4 kernel was already broken. See the commit messages for more detail.

This needs https://github.com/NixOS/nixpkgs/pull/434827 to be merged first to pass eval, but opening this up for review now.

Pinging maintainers of dropped packages:

* `arangodb` – @flosse (already discussed with jsoo1 in https://github.com/NixOS/nixpkgs/pull/255012#issuecomment-3172076400)
* `collada2gltf` – @ShaddyDC
* `obliv-c` – @7c6f434c
* ~~`{titanion,torus-trooper,tumiki-fighters}` – @fgaz~~ Saved!

cc @trofi @wolfgangwalther

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/435019
base-commit: cc17aa283cae8b37804f7f6f0fb9240037063dd3
