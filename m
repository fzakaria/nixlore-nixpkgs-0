From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vmTools: fix `img` collision with pkgs.img, add `kernelModules` arg
Date: Thu, 11 Jun 2026 15:24:18 +0000
Message-ID: <530764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530764
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#530133 changed all-packages.nix from

```nix
vmTools = callPackage ../build-support/vm {
  img = stdenv.hostPlatform.linux-kernel.target;
};
```

to

```nix
vmTools = callPackage ../build-support/vm { };
```

and changed the function default to `img ? kernel.target`. Since `pkgs.img` exists, `callPackage` now auto-fills the `img` argument with that attribute and the default is never used. Anything going through `runInLinuxVM` (make-disk-image, `nixosTests.bootspec.*`, etc.) then fails with:

```
qemu: could not open kernel file
'/nix/store/...-linux-.../...-img-0.5.11': No such file or directory
```

Rename `img` to `kernelImage` so it no longer collides with a top-level package.

The same commit also broke callers that override `kernel` with an `aggregateModules` tree (the in-tree zfs image builders, disko), since that has no `.target`. The single `kernel` argument was being used for two unrelated things: the boot image for `qemu -kernel` and the module tree for the initrd. Split the latter out into a new `kernelModules` argument (defaulting to `kernel`), point the zfs image builders at it, and throw a clear error explaining the migration when `kernel.target` is missing.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/530764
base-commit: 0405f43b83894ec3ff8eaba8eadea8a061099990
