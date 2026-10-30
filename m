From: "Nomadcxx" <Nomadcxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gslapper: init at 1.5.4
Date: Fri, 30 Oct 2026 14:47:04 +0000
Message-ID: <581000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581000
X-GitHub-Login: Nomadcxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages gSlapper 1.5.4, superseding the v1.4.0 proposal in #483358 and following [gSlapper#37](https://github.com/Nomadcxx/gSlapper/issues/37). Uses the GPL-3-only license and includes `gst-libav` for H.264 playback.

I'm the upstream author and have added myself as co-maintainer alongside @nikolaizombie1, who opened #483358.

Addresses puiyq's review: removes `procps` from both input lists and patches `pidof` to its Nix store path. The GApps hook supplies GStreamer plugin paths.

Parts of the package expression were drafted with LLM assistance; I reviewed and tested the result. The `x86_64-linux` build passed with `doCheck = true`; all four Meson tests passed. Both installed commands passed `--help` with an empty PATH.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/` (`gslapper --help` and `gslapper-holder --help`).
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581000
base-commit: 5eb598da22ce76bc18ec85ecc1de66ca838b3514
