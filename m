From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib.systems: rust: Make rustcTargetSpec the primary entrypoint
Date: Sat, 27 Sep 2025 15:06:01 +0000
Message-ID: <446668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446668
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**For reviewers**: If there's a Rust derivation under some platform that

- Builds with current Nixpkgs
- Has eval changes at all

I consider this a bug in this PR. This is my goal.

- - -

This is what I would call "Project `rustcTarget = cargoShortTarget`". Well, that's the middle step, where the broken and the working coexist. Eventually we should really clean up `*Platform.{rust,rustc}`.

I want to make custom Rust target work in Nixpkgs, with something as "simple" as:
```
import <nixpkgs> {
  crossSystem = {
    config = "mips64el-unknown-linux-gnuabi64";
    gcc = { # Obviously you need to configure the C compiler too
      arch = "mips3";
      float = "hard";
      abi = "64";
    };
    rust.rustcTargetSpec = "${./rust}/mips64el_mips3-unknown-linux-gnuabi64.json";
  };
}
```
The reason I believe that `rust.platform` couldn't work is because we cannot create directories with `builtins.toFile`. I do not believe that the old `toFile` approach is worth preserving - if you're doing custom Rust targets, you most likely have a JSON target specification anyway. It would be easier to use that.

Currently, I have some basic std-using stuff working like microfetch. I also got stc-ng working once upon a time (https://github.com/dramforever/nixos-loongson2f) using this approach to specify basenames.

More observations:

`rustcTarget` is broken. I'm pretty sure nobody knows what it is supposed to be. Every single use in Nixpkgs should be replaced with either `rustcTargetSpec` or `cargoShortTarget`. So, whatever it was supposed to be for, it clearly didn't happen. If it were to come up again somehow, a new name would be better.

This custom target stuff is also *really* undertested, because the only user of custom Rust target in Nixpkgs is `rust-hypervisor-firmware` and that's it.

I also don't know why #95542 says std doesn't work for custom targets...

TODO:

- [X] doc: Explain `"${./path/to/dir}"/target-spec.json"` better (Better enough for review)
- [X] Test `lib` changes for breakages (No changes in `lib.mapAttrs (_: lib.systems.elaborate) lib.systems.examples`)
- [X] Test rust-hypervisor-firmware (No eval changes, tested with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux (cross compiling `microfetch` to ["mips64el_mips3-unknown-linux-gnuabi64"](https://github.com/dramforever/nixos-loongson2f/blob/8b37597eb8ec08b71cb37d2d4c7fd97eab4eccf7/rust/mips64el_mips3-unknown-linux-gnuabi64.json), and running under `qemu-mips64el`, also confirmed that the target has been applied)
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/446668
base-commit: ee234284495a7ff3ecffb062595102fdc4fbe617
