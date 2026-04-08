From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/etc: clear stale opaque markers from mutable overlay upperdir
Date: Wed, 08 Apr 2026 14:41:52 +0000
Message-ID: <507963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507963
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `system.etc.overlay.enable = true` with `mutable = true`, creating a directory in `/etc` that does not yet exist in the lowerdir causes overlayfs to mark it opaque in the upperdir.
This is correct at creation time, but becomes stale when a later generation adds entries under that directory: the opaque marker hides them.

For example: `stage-2-init.sh` runs `install -d /etc/nixos` on every boot. When `/nixos` is absent from the metadata layer, `/.rw-etc/upper/nixos` becomes opaque.
Switching to a generation that adds `environment.etc."nixos/*"` then silently fails to expose those entries in `/etc`.

This PR fixes this by walking the newly-mounted metadata layer before the overlay is (re)mounted and removing `trusted.overlay.opaque` from any upperdir directory that now has a counterpart in the lowerdir.
This turns those directories back into merged views: user-placed files and individual whiteouts are preserved, only the blanket hiding of the lowerdir content is undone.

The fixup is implemented as a new `clear-etc-opaque` entrypoint in the `nixos-init` binary so that the initrd stays bash-free; it is called from both the initrd `rw-etc` service (boot) and the activation script (`switch-to-configuration`), since the upperdir persists across reboots.

The first commit adds a failing regression test, the second adds the `nixos-init` entrypoint, the third wires it into the etc overlay module.

Fixes #505475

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507963
base-commit: 8cf389d2e46b782ad9ab2c82361dd3679f656022
