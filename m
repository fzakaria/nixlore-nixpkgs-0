From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub2: refactor platforms logic, avoid abusing `meta.broken`
Date: Sun, 27 Jul 2025 16:44:52 +0000
Message-ID: <428878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428878
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we used `platforms.gnu`, plus `platforms.linux` for Grub2's available platforms, but not all of them can build if we ask for a specific grub variant (like EFI). So `canEfi` is there to compare `stdenv.hostPlatform.system` against [efiSystemsBuild](https://github.com/NixOS/nixpkgs/blob/7031bfa3a922e4fac87d28cb2f0475878d72e12d/pkgs/tools/misc/grub/default.nix#L41-L49). But it's used as an assert, which is bad and fixed by [grub2_efi: turn asserts into meta.broken #427180](https://github.com/NixOS/nixpkgs/pull/427180).

However, as we know, the Grub2 package has been unmaintained for a while and has different variants with their available platforms loosely defined; it has never been restructured in a unified way. See:

- There is `if xenSupport` that overrides [meta.platforms](https://github.com/NixOS/nixpkgs/blob/7031bfa3a922e4fac87d28cb2f0475878d72e12d/pkgs/tools/misc/grub/default.nix#L664-L670) if we're building `pkgs.grub2_xen`. That's the PVGrub2 used by Xen.
- `pkgs.grub2_efi`, however, has no such treatment. An assert (and later `meta.broken`) is used to block platforms that can't do EFI.
- The `pkgs.grub2_xen` is documented to be available for `x86_64-linux` and `i686-linux`, but `efiSystemsBuild` is reused for building it, but not all of them can produce a proper PVGrub2 binary.

So I think it would be worthwhile to restructure them and document the supporting status of each variant clearly in `meta.platforms`, and this is a part of what this PR is trying to do.

Regarding the use of `meta.broken` (and the use of it on the other 2 argument misuse situations in particular), I'm sorry for questioning this in this way, but I believe it's semantically incorrect, and potentially misleading to the user. Assertions are the correct contract for disallowed feature combinations: they’re not broken, they’re logically nonsensical. `meta.broken`, however, is for actual broken packages, or known-unbuildable targets; it would mislead end users, who might think support is missing rather than invoked incorrectly.
- We have `assert !(efiSupport && xenSupport);` before, that reads "don't build a Grub2 package that is both EFI and Xen, that's nonsense."
- `meta.broken = efiSupport && xenSupport;`, however, reads "the EFI+Xen variant of Grub (like `pkgs.grub2_efi_xen`) is broken"
- For the ZFS support, there is no `pkgs.grub2_zfs`; the Grub2 with ZFS support is built locally [once the corresponding option is set](https://github.com/NixOS/nixpkgs/blob/3ff0e34b1383648053bba8ed03f201d3466f90c9/nixos/modules/tasks/filesystems/zfs.nix#L814-L817). But imagine someone who tries to install NixOS on their zpool without reading much into the documentation, they might build the Grub2 with ZFS support but forget to pass `zfs` as its dependency, then seeing the broken message might mislead them that the ZFS support of Grub2 is currently broken, and they should try another day.
- The `pkgs.grub2_xen` is for booting guests that use the old PV guest type. We (the Xen team) are cooking up the support of PVH (as [#374753](https://github.com/NixOS/nixpkgs/pull/374753)), which is the new guest type that a modern Xen Project hypervisor can run, and will eventually replace the old PV type. Until then, we will have more conditions to stack to the `meta.broken`, which makes it more misleading for future users and contributors.

Also, correct me from wrong: Unlike `efiSupport`, which will be built once `pkgs.grub2_efi` is evaluated, `zfsSupport` and `xenSupport` default to `false`, so our Hydra/CI won't evaluate them, right?

So I reverted the other 2 argument misuse situations back to asserts, but this one is open to discussion:
- Do you think we should give loud, early assertion failures if they do not harm CI?
- Or, if we don't like assertions, can we just remove them to avoid misleading? (In my attempts, build with `xenSupport = true; efiSupport = true;` will not result in failure, though the artifact might be meaningless; and even `zfsSupport = true; zfs = null;` will not fail the build, but whether or not this thing can boot a zpool is another story.)

cc @wolfgangwalther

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428878
base-commit: a361eb489fbafd3c8773864747a4a04bc6a10515
