From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Fri, 30 Oct 2026 15:56:48 +0000
Message-ID: <581031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [herdr-core](https://herdr.dev/core) (`hc`), which runs terminals and coding agents headlessly and keeps them running after you leave, and [herdr-desktop](https://herdr.dev) (`herdr-app`), the desktop app on top of it.

This combines my packaging with @Munksgaard's from #580925 and adds Darwin support from @iamppborah. Both are maintainers of the two packages and co-authors of both commits.

Notes for review:

- **No wrapper for herdr-desktop.** herdr-core passes the app's environment on to every terminal it starts, so a wrapper's `LD_LIBRARY_PATH` would leak into every shell. The dlopened libraries go on the RUNPATH instead, like zed-editor.
- **`hc machine add` downloads instead of copying.** Upstream copies its own binary to a machine with the same OS and CPU. A Nix-built `hc` does not run without its store path present, so every machine gets upstream's statically linked release build of the same version.
- **herdr-desktop patches one settings string**, which tells Nix users to update with git. Reported upstream as herdrdev/herdr-app#136.
- **Darwin:** tests are off in both packages. The sandbox gives herdr-desktop's render tests no Metal, and blocks localhost networking and notifyd, which herdr-core's tests need. Ghostty's build calls `xcrun`, `ln`, `cp` and `ranlib` by absolute path, which the sandbox lacks, so those are substituted.
- **herdr-desktop does not build reproducibly yet.** A proc macro in its quickjs-jit dependency emits code in HashMap order. herdr-core builds bit-identical on Linux.

The packages were written with Claude Code (Claude Opus 5.5). I reviewed every change, built both packages and used them on NixOS, including `hc machine add` against a second NixOS host. I also built both in the sandbox on an Intel Mac against nixos-26.05 and started the app there; @iamppborah built them on aarch64-darwin.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581031
base-commit: 54de6a06226b3ac00fa6446a28b3087205fe7042
