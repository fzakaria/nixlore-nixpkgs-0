From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Sat, 31 Jan 2026 17:09:43 +0000
Message-ID: <485667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://typst-community.github.io/tytanic

Used code from [`pkgs/by-name/ty/typship/package.nix`](https://github.com/NixOS/nixpkgs/blob/dc98539d97f206d29ce148c5b013f71412bd7678/pkgs/by-name/ty/typship/package.nix) and [`pkgs/by-name/ty/typst/package.nix`](https://github.com/NixOS/nixpkgs/blob/dc98539d97f206d29ce148c5b013f71412bd7678/pkgs/by-name/ty/typst/package.nix).

I've wanted to have this in Nixpkgs for a long time, but no one took the initiative. Me, and many others use it for testing Typst packages.

Since v0.2.2 was latest for a very long time, it was used by many for a long time. And I switched to v0.3.3 only today. Since tests can break between version upgrades, I used v0.2.2 for a bit longer.

Because of all this, I want to have at least v0.2.2 and v0.3.3 cached, so that anyone can just use them without building, etc. I will open a new WIP PR after this one is merged, and wait until this version is available in `nixos-unstable`.

However, there are 5 more versions in between. Ideally, it would be nice to have them all cached, but it's kind of a lot of versions. I'm fine with waiting for a month (at least?) until v0.3.3 is available to use. IMO, this kind of tooling should be very accessible, i.e., all "latest" versions available. This is the only testing tool that we have at the moment, apart from hand-rolling some shell scripts or just manually `typst compile`ing some tests to PDFs with no timestamp (there are some minor issue there https://github.com/typst/typst/issues/7683).

I was also wondering about multi-line formatting of `nativeInstallCheckInputs`, and whether it's needed. If there is a single item, maybe even `buildInputs` can be written in one line (and `passthru.updateScript`)? I just like it to be more compact. There is probably a near zero chance of both of them being modified in the future.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485667
base-commit: caa0c669a1e99ea33724e55e7aa634546553dd48
