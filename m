From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] {log4shib,opensaml-cpp,shibboleth-sp,xml-security-c,xml-tooling-c}: migrate source to codeberg, adopt, fix build failure
Date: Mon, 27 Apr 2026 01:00:43 +0000
Message-ID: <513836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513836
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The https://git.shibboleth.net git forge has been replaced by Codeberg and is no longer reachable.
The hashes have not changed, neither for the sources nor the patches, so this commit should be a no-op.

   `opensaml-cpp` was failing, but this is not new, so not related to the migration.
```
$ hydra-check --arch=x86_64-linux opensaml-cpp
Build Status for nixpkgs.opensaml-cpp.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.opensaml-cpp.x86_64-linux
✖ (Failed)             opensaml-cpp-3.0.1  2026-04-23  https://hydra.nixos.org/build/326842806
✖ (Failed)             opensaml-cpp-3.0.1  2026-04-10  https://hydra.nixos.org/build/324268931
✖ (Failed)             opensaml-cpp-3.0.1  2026-03-16  https://hydra.nixos.org/build/322161363
✖ (Failed)             opensaml-cpp-3.0.1  2026-02-13  https://hydra.nixos.org/build/319759816
✖ (Failed)             opensaml-cpp-3.0.1  2026-01-07  https://hydra.nixos.org/build/317884143
✖ (Failed)             opensaml-cpp-3.0.1  2025-12-17  https://hydra.nixos.org/build/314210973
✖ (Failed)             opensaml-cpp-3.0.1  2025-11-14  https://hydra.nixos.org/build/313195249
✖ (Failed)             opensaml-cpp-3.0.1  2025-11-11  https://hydra.nixos.org/build/310422086
✖ (Failed)             opensaml-cpp-3.0.1  2025-10-15  https://hydra.nixos.org/build/310138384
✖ (Dependency failed)  opensaml-cpp-3.0.1  2025-10-10  https://hydra.nixos.org/build/308861554
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513836
base-commit: bd35882ccc192e4e7371b6bea8f8b22c2a356c26
