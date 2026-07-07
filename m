From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nsd: 4.14.3 -> 4.15.0, clean up package a bit
Date: Tue, 07 Jul 2026 13:30:10 +0000
Message-ID: <539271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539271
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

* Update NSD to 4.15.0, [changelog](https://github.com/NLnetLabs/nsd/blob/4dd29b6aa7a2c858171523f33d3e271c6567df20/doc/ChangeLog).
* This update uncovered a compilation issue when building against LibreSSL with `bind8Stats = true`, which [I submitted a fix for upstream](https://github.com/NLnetLabs/nsd/pull/495) that I also included as a patch here.
* To be able to use patches with this package, we need to stop overriding `patchPhase`, so move the current patch step to `postPatch`. Drop `prePatch` entirely as it was dead code, and I’d rather err on the side of changing fewer things as this package is already complex.
* While testing that the binary works by running `result/bin/nsd -v`, I noticed it prints its configure flags which contain store paths of `openssl-dev` and `libevent-dev`. The `-dev` paths are not needed at runtime, stripping them shaves 3.7 MiB off the closure size.
* (This new version is now serving all DNS queries for my personal domains, so I can confirm that at least my configuration still works.)
---

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy]. Zero AI was used in this change and in the upstream contribution.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539271
base-commit: 27b88e03a4412fde83a7bbdcd4b88eb8245a15c7
