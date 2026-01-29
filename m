From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] auto-patchelf: Fix ignore-missing for dlopen with multiple sonames
Date: Thu, 29 Jan 2026 10:50:30 +0000
Message-ID: <485011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485011
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, I was trying to locally update the [terraria-server] package to 1.4.5.2 (the latest version). Turns out that the build of SDL3 in that pre-built binary switched to one that includes a `.note.dlopen` section for all the possible runtime dependencies (such as for X11, Wayland, Pulseaudio, etc.). This caused the `autoPatchelfHook` step to fail, since it didn't find the dependencies, but since this is for running a headless server, these dependencies don't end up being used, so I tried to add them to the ignore-missing list (`autoPatchelfIgnoreMissingDeps` in the nix config). This is when I encountered a bug in the script.

One of these missing dependencies gets printed as `any(libGL.so.1, libOpenGL.so.0)` in the console output, indicating that the note section lists both names as being valid. As soon as I put **anything** in the ignore-missing, the script throws an `AttributeError` when checking for an entry in `ignore-missing` that matches this dependency. This is because while both that check and the type annotation for `Dependency.name` expects the type `Path`, this case causes it to be set to a value of type `str`.

I was able to easily fix this by changing the type annotation to `str` and changing the cases where it's initialized to a `Path` value to instead assign it to the value of its `.name` attribute. This easily fixed the typing issue, and seems like a better fit for a "name" attribute. However, I also thought about how ignore-missing and these multi-soname entries should actually interact. Originally, I was thinking it would match the full "name" with the "any()" part (so something like `--ignore-missing "any(libGL.so.1, libOpenGL.so.0)"`. However, I realized that, with the way that the argument takes filenames with wildcards, it would be better to match against the individual names, and ignore it if any of the values in the ignore-missing list match any in the dependency's sonames list (so either `--ignore-missing "libGL.so.1"` or `--ignore-missing "libOpenGL.so.0"` would work). To facilitate this, I added another attribute to the `Dependency` class that contains a list of Paths that were either matched if `.found == True` (which always has a length of 1) or the list of all the candidates that could have matched but didn't if `.found == False`, with this being used for handling the ignore-missing list.

I also updated the version number in `package.nix` for this change. It looks like it hasn't been bumped for the past few changes, but I figure this is a change that *should* be done when the script is changed, so I did it here. Let me know if you'd rather I don't do that, and I can revert it.

[terraria-server]: https://github.com/NixOS/nixpkgs/blob/7d5ac2d0f8c739cfae8935e705914cf86e929c26/pkgs/by-name/te/terraria-server/package.nix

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
GitHub: https://github.com/NixOS/nixpkgs/pull/485011
base-commit: f87d02ce0c3e73e60305e95de2a7276bf2239650
