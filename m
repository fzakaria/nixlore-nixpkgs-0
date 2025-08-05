From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jetbrains: add FHS support
Date: Tue, 05 Aug 2025 08:34:53 +0000
Message-ID: <431116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431116
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds buildFHSEnv variants for all JetBrains IDEs on Linux, allowing people to opt into using an FHS-like environment whenever required by the software being developed.

Each product now exposes:
- .fhs: FHS environment with default dependencies
- .fhsWithPackages: FHS environment with additional packages

The FHS environment includes common dependencies like .NET runtime libraries, Xorg components (e.g. for AvaloniaUI), browser dependencies for plugins, and misc development tools.

Testing: All JetBrains IDEs can be run with `nixpkgs.jetbrains.<product>-fhs`

I tested with:
```
(jetbrains.aqua-fhs.override {forceWayland = true;})
(jetbrains.clion-fhs.override {forceWayland = true;})
(jetbrains.datagrip-fhs.override {forceWayland = true;})
(jetbrains.dataspell-fhs.override {forceWayland = true;})
(jetbrains.gateway-fhs.override {forceWayland = true;})
(jetbrains.goland-fhs.override {forceWayland = true;})
(jetbrains.idea-community-fhs.override {forceWayland = true;})
(jetbrains.idea-ultimate-fhs.override {forceWayland = true;})
(jetbrains.mps-fhs.override {forceWayland = true;})
(jetbrains.phpstorm-fhs.override {forceWayland = true;})
(jetbrains.pycharm-community-fhs.override {forceWayland = true;})
(jetbrains.pycharm-professional-fhs.override {forceWayland = true;})
(jetbrains.rider-fhs.override {forceWayland = true;})
(jetbrains.ruby-mine-fhs.override {forceWayland = true;})
(jetbrains.rust-rover-fhs.override {forceWayland = true;})
(jetbrains.webstorm-fhs.override {forceWayland = true;})
(jetbrains.writerside-fhs.override {forceWayland = true;})
```
and verified every IDE boots as intended.

https://github.com/user-attachments/assets/5c2cf42f-ceb4-4cfd-80ec-0cb8e22dd2ed

In `Rider` I verified the functionality of the FHS environment.
Above is `nexusmods-app` package (.NET + AvaloniaUI (libSkia) + other native components) built from source.

## Misc Notes

Still fairly new to Nix (3 weekends of experience), so review and discuss with scrutiny please.
Currently doing what I can to make it an environment that can become my daily driver- little by little.

In any case, the implementation pattern here was taken from the `vscode` package, `/home/sewer/projects/nixpkgs/pkgs/applications/editors/vscode/generic.nix` (and its forks); down to the package naming with the `-fhs` prefix in order to keep consistency.

I did do `if stdenv.hostPlatform.isLinux then ${product}.fhs else null;`.
Part of me wonders if that's a bit of an antipattern, I'm not really sure here.
In theory, someone could install the IDE via `home-manager`, than a linux (nixOS) user could give it to a darwin user; in which case you'd get no IDE. I wonder if I should instead delegate to the FHS-less package. Thoughts?

## Related Issues

fixes #350147
- https://github.com/NixOS/nixpkgs/issues/350147

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/431116
base-commit: 4199f186ecc15a2a56db94152f855606728aeace
