From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 02:32:03 +0000
Message-ID: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VT1 is the upstream default for various display managers, including GDM and SDDM, and indeed most distros these days put their display managers there. VT7 was historically used because there was a single X server there and VTs 1-6 were reserved for static getty instances. Nowadays getty is launched dynamically on unused VTs via `logind`, and there is a separate X / Wayland server on a different VT per graphical session.

Remaining on VT7 is unaligned [with upstream expectations](https://0pointer.de/blog/projects/serial-console.html). For instance, `logind` does *not* dynamically start getty on `tty1` because the expectation is that the distro will decide whether a getty or a display manager will go there. VT7 has also caused at least one major bug in #309190 (which blocks enabling systemd initrd by default). It *probably* also harms any efforts for flicker-free boot.

The main reason we haven't done this already is because `switch-to-configuration switch|test` will see an inactive `autovt@tty1.service` unit and try to start it, which kills the display manager thanks to the `Conflicts=autovt@tty1.service` directive that would be used to prevent `autovt@tty1.service` starting in the first place. This PR does not resolve this problem with `switch-to-configuration`, and instead disables `autovt@tty1.service` altogether when a display manager is enabled. This has the drawback that there won't be a getty on `tty1` when the system boots into `multi-user.target` rather than `graphical.target`, but I think that's an acceptable tradeoff.

As is, this PR is written to *strictly* enforce VT1 for all display managers, and remove any configurability. Options were considered that allowed the initial VT to be configurable for all display managers that allow it, but it seems better to just align with upstream expectations and simplify.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/428972
base-commit: 8845a9ba586fe957904ef5a2b3f68dc7b06c4774
