From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terraria-server: 1.4.5.0 -> 1.4.5.3
Date: Thu, 29 Jan 2026 14:09:36 +0000
Message-ID: <485058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485058
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not work as is, as it currently depends on another PR. The game is also getting a lot of rapid hotfixes, so it would probably be a good idea to wait for the updates to slow down before updating the package in nixpkgs. I'm making this PR now mostly for reference.

Starting with version 1.4.5.1, the builds changed the build of SDL3 included to one that includes a `.note.dlopen` section that lists all the potential runtime dependencies (such as for X11, Wayland, Pulseaudio, etc.), which causes build errors when `autoPatchelfHook` can't find the libraries. This *would* be a simple use-case for `autoPatchelfIgnoreMissingDeps`, but currently `auto-patchelf` has a bug that prevents that from working with dependencies with multiple potential names, which some of the entries in this SDL3 build has (such as for the OpenGL so). This PR assumes that the changes from #485011 are present, which fixes this bug.

If we want to get this working without that PR (eg. if we want to backport this, but not the script change, or if the other PR gets blocked from merging), then really the only options would be to either strip the `.note.dlopen` section from the so or replace the so entirely before the `autoPatchelfHook` runs. I'm not 100% sure which method would be best to go about that if we want to go that route, so I'd appreciate any advice on how to approach that if we want to go that route.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485058
base-commit: 864c6196e057552853439083705dc00ef120e3bd
