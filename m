From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] librsvg: fix gdk-pixbuf SVG loader on Darwin (fixes inkscape)
Date: Sat, 16 May 2026 13:06:15 +0000
Message-ID: <520909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520909
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #383860

I tried to get inkscape working on darwin and was fiddling with the themes. Eventually I asked Claude, who found the problem in a few minutes.

The reason why inkscape crashes with an error message about the icon is not tha the icon is missing (not any more, at least) but that the librsvg library used to load the icon was broken on darwin, and hence the image was "missing".
gdk-pixbuf famiously only loads .so files, even on darwin which otherwise commonly uses .dylib. Upstream librsvg still produces a .dylib library, which the packagers then need to rename. There has been discussions upstream about fixing this, but until they do, we need a workaround.

Mirror the workaround in gdk-pixbuf's own derivation: patch the binary, rename to .so, then regenerate the cache before merging.

This fix:
 - does not affect using librsvg without gdk-pixbuf
 - when loading through gdk-pixbuf on darwin, it was broken before and should work with this fix

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/520909
base-commit: 217e47b25eedf4807b431298c6a4951784a2d90f
