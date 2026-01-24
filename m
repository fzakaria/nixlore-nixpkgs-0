From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Sat, 24 Jan 2026 23:09:24 +0000
Message-ID: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly a resurrection of #91518, but I have addressed a few of the issues people had, and also some general thoughts
- webfonts: woff only comes up in 93 files according to github search, vs 616 for ttf, which is probably the most common format we have. I've decided to create `installWebfonts` that defaults to false, so that way fonts that particularly want to package these can, but I figure in the general case they won't be missed (or were already in src but forgotten about to package)
  - I have decided to not bother with .eot fonts, as explained in the comments of the original PR, it is even more outdated of a format now
- disabling phases: personally, I'd rather have a clean general case, and most fonts are packaged as not much more than moving files around. I've left `patchPhase` enabled because this seems the most contentious. If a font has a really complicated build process, it should probably be using `stdenv` anyway, no sense in trying to handle every single font with this just because of the function name
  - EDIT: actually, this is mostly only an annoyance with fixupPhase, so we only really need to bother with that.
  - EDIT2: messing with phases turns out to be not really worth the effort or the odd results for people using this
  - as a quick heuristic, only 41 files match `ttf AND buildPhase` in github search, but scanning through, many of these are just doing essentially the same thing as our new `installPhase`
- selective installation: deletion can be done easily in postInstall if there's weird issues, I'm really not too fussed about this, if it's a massive set of multiple sources it should (imo) have it's own mechanism for subsets (see `komika-fonts`)
- fontconfig: out of scope for what I know how to handle, could be interesting later but it is out of scope as far as I'm concerned here

Oh also I attempted to make finalAttrs work based off of another PR I saw, no idea if I did it properly, but that's why I chose to migrate these two packages in particular for a start.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/483493
base-commit: ff5bcd5d62686903a6ad63faab0c77f5b7b5d9d9
