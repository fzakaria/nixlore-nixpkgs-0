From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tauon: 11.1.1 -> 12.0.0
Date: Tue, 25 Aug 2026 19:29:07 +0000
Message-ID: <556498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556498
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After: #549863 (based on it, since it has quite a few reviews already and touches the same file)
This PR would also fix the related issue (#549538) by just not crashing when the tray icon is not created, because of https://github.com/Taiko2k/Tauon/commit/7c7bbd167c97acfca3ba077bf0fab7df36b008d0.

Release Notes: https://github.com/Taiko2k/Tauon/releases/tag/v12.0.0
Full Changelog: https://github.com/Taiko2k/Tauon/compare/v11.1.1...v12.0.0

The first (new) commit updates the version and hash.
The second fixes a crash on launch (and the related non-critical error during the build).

I'm unsure if the crash is replicable without `audio.use-pipewire = true`, but it's worth fixing either way.
It was introduced by https://github.com/Taiko2k/Tauon/commit/1f555d011d816ec55657575a5c8b04a54b21ab11, which set up `setuptools` to compile `phazor.c` with pipewire using some hardcoded `/usr/include` library paths, so I just `substitueInPlace`d them with the actual library paths from the `pipewire.dev` package.
There may be a better way to do that, but it seems fairly straightforward and will fail loudly.
Adding `pipewire`/`pipewire.dev` to the `LD_LIBRARY_PATH` doesn't work, since `phazor.c` is using `<pipewire/pipewire.h>` directly.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556498
base-commit: d0997710f90cafcbc9a76d89305f635928b2d175
