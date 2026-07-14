From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-artwork.wallpapers: add KDE Plasma 6 support
Date: Tue, 14 Jul 2026 03:50:42 +0000
Message-ID: <541677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541677
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if the nixos-artwork stuff is retired / deprecated (since the repository is archived), but I made this change for myself, so I figured I'd try contributing it either way.

The [nixos-artwork wallpapers](https://github.com/NixOS/nixos-artwork/tree/master/wallpapers) have derivations in nixpkgs, which includes setting up the directory structures expected by both GNOME and KDE Plasma. However, the metadata is only created using Plasma 5's `metadata.desktop` standard. With Plasma 6, KDE changed the way the metadata needs to be specified, requiring a `metadata.json` file, and expecting the image names to match their resolutions (for multi-resolution support). This PR adds the expected files to the wallpaper derivations so that they are recognized by KDE Plasma 6.

I kept the Plasma 5 metadata in the derivations, in case they are still required for some reason (namely, for anything that consumes the `passthru.kdeFilePath` value). However, we could also consider removing the Plasma 5 support, as I don't believe Plasma 5 is included in nixpkgs at this point. Let me know if you want me to add that change to this PR (otherwise it can be left for its own PR, to keep this PR backport-friendly).

I also made one other unrelated change I discovered while making the Plasma 6 changes, which is fixing the `pname` value for `simple-dark-gray-bottom`. This was incorrectly set to `"simple-dark-gray"`, conflicting with another wallpaper's `pname`, which caused issues with derivation building. I simply set the `pname` value to match the wallpaper name to correct for this.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/541677
base-commit: 20b00b9611b34d6ae4daceb127ef21b3894d1e42
