From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] auto-patchelf: add --enforce-priority option
Date: Sat, 31 Jan 2026 19:22:11 +0000
Message-ID: <485705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485705
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the issues I was having with the `terraria-server` and the [bugfix PR I made for auto-patchelf](https://github.com/NixOS/nixpkgs/pull/485011), I've been thinking about the core issue I was having, and came up with a potential feature for auto-patchelf that would simplify it significantly.

[The standard for the `.note.dlopen` section](https://uapi-group.org/specifications/specs/elf_dlopen_metadata/) specifies an optional priority field with three potential values: required, recommended, and suggested (with recommended being the assumed default if it isn't specified). Currently, the only way to ignore a missing library of any priority is to list it in the ignore list, but it's likely that all the libraries with the same priority will want to be required or ignored together. For example, a library with a bunch of suggested dependencies may simply want to be ignored for a "minimal" install.

This PR adds a new command-line option for this tool I've named `--enforce-priority` (the name can be changed if someone comes up with a better one), which sets a minimum priority level that will cause auto-patchelf to error if it's missing. So `--enforce-priority=required` will only error for required dependencies, `--enforce-priority=recommended` will error for required or recommended dependencies, and `--enforce-priority=suggested` (the default) will error for any dependencies. All dependencies from the `.dynamic` section are treated as required dependencies, and this option does not provide a means of ignoring missing required dependencies (the ignore list can be used if that's somehow needed).

This is intended to act as a simpler option for ignoring missing optional dependencies. For example, patching a pre-built SDL3 for a headless setup (with my bugfix PR) requires [all of these ignores](https://github.com/NixOS/nixpkgs/blob/0800dace4d65e2b9db2084dfc33c2aba9ecc29b5/pkgs/by-name/te/terraria-server/package.nix#L46-L78), whereas with this PR, the same thing can be achieved with `autoPatchelfFlags = [ "--enforce-priority=required" ];`. (Note, this doesn't *replace* my other PR, but will probably require a rebase of one if the other is merged.)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/485705
base-commit: f87d02ce0c3e73e60305e95de2a7276bf2239650
