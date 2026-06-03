From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Draft: nixos/qemu-vm: expose only the store closure when mouting the host store
Date: Wed, 03 Jun 2026 21:51:05 +0000
Message-ID: <527752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527752
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qemu-vm.nix` module gets a new `mountHostNixStoreClosureOnly` option.
The option mounts the user's host store with a lightweight projection (a "sub-store") of the VM closure, providing both great performance and correct security/privacy.

There are currently three ways to configure how the VM store is built:
- `mountHostNixStore` (default): Mounts the store via 9p. Fast, but exposes the whole host store inside the VM.
- `useNixStoreImage`: Builds an `erofs` image at runtime. Slower at runtime, but exposes only the closure of the VM.
- `useBootLoader`: Builds a full qcow2 image with the closure inside it. Slowest at build time, exposes only the closure of the VM, duplicates the closure inside the qcow2 image, and thus into the store.

This PR proposes a fourth way, by combining both `mountHostNixStore` and (the new) `mountHostNixStoreClosureOnly` option. This method is fast, exposes only the closure of the VM inside the guest and does not store anything else into the store. In practice, this is implemented by wrapping the virtiofsd daemon through a light binary `nix-substore` over an `unshare`d mount and user namespace. The binary reads the closure of the VM from a file built with `pkgs.closureInfo` and bind-mounts each store path into a tmpdir, which is the new so-called sub-store. The overhead consists only of `O(n)` calls to the `mount` syscall.

In an effort to standardize the way `sharedDirectories` are implemented, this PR moves all the `sharedDirectories` from 9p to `virtiofsd`. `virtiofsd` is ["much faster"][much-faster] than 9p. However, `virtiofsd` does not implement the `mapped-xattr` and `mapped-file` security modes that 9p provides. In the current implementation, the only option for affected users would be to re-implement the shared directories themselves by using `qemu.options` and `fileSystems`.

If we cannot reach a consensus that the `securityMode` of 9p can be ignored in this re-implementation of the shared directories, I am open to supporting both 9p and `virtiofsd` and making the modifications required to support both.

As a side note, I would like to point out that, in the future, NixOS containers could be modified to also use the `nix-substore` binary (responsible for setting up the sub-stores) and expose only the closure of the container instead of the whole store.

I recommend that you review the PR commit by commit.

# TODO:
- [ ] Update the CHANGELOG,
- [ ] Maybe update the wiki? The nixpkgs manual?
- [ ] Update `nix-store` to add a check that the current mount namespace is not the root one ;
- [ ] Allow `nix-store` to mount something else than `/nix/store`, just in case ;
- [ ] Fix all the tests that will fail ;
- [ ] Add (NixOS?) tests for the substore ;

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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

[much-faster]: https://www.phoronix.com/news/VirtIO-FS-Linux-5.4-File-System

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527752
base-commit: dea799a3f199ef7ddc6747ea743a5716382c1db0
