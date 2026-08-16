From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Sun, 16 Aug 2026 05:50:07 +0000
Message-ID: <553221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drastically improves the performance of `ld-wrapper` with large `NIX_LDFLAGS`.

- Canonicalize all library paths at once. In the case where some of the library paths do not exist, then the implementation degrades to the slower behaviour.
- Cache processed libraries to avoid unnecessary processing
- Avoid globbing all the files in a library, instead iterating over the passed `.so` files.

In testing, this decreased the execution time of the script (excluding the linker) from 0.8s to 0.03s.

Some additional context for why my `NIX_LDFLAGS` is so large: https://discourse.nixos.org/t/argument-list-too-long-due-to-inflated-nix-cflags-compile/77367
ROS has a bad habit of not really having a distinction between packages which are libraries and packages which aren't, so it's kinda a mess.

Note: this has not actually been tested in nixpkgs itself, rather I was testing this manually outside of nixpkgs.
I'm new(ish) to nix in general, and have not actually built this, however I'm like 95% sure that this should work and has identical behaviour.

I've PR'd against staging, as afaik this is going to require a rebuild of Everything.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/553221
base-commit: b494ddd434b36283f38b55cdef7db89ebdf90101
