From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-initrd-ng: don't error out if a copy source is nonexistent
Date: Wed, 27 May 2026 16:19:57 +0000
Message-ID: <524907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524907
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the source of something that we normally copy into the initrd doesn't exist, or one of its parent directories doesn't exist, don't error out. Instead, assume this means that thing, whatever it is, isn't needed in the system configuration whose initrd we are constructing; skip that path and go on.

A concrete example of a system configuration that requires this change to build successfully is
```nix
  boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linuxManualConfig {
    inherit (pkgs.linuxKernel.packageAliases.linux_default.kernel)
      src version modDirVersion;
    configfile = ./monolithic.kconf;
  });
```
where `monolithic.kconf` specifies `CONFIG_MODULES=n`.  The modules-shrunk package for a monolithic kernel is completely empty -- not even an empty `lib/modules` directory -- so, without this change, make-initrd-ng barfs because it always tries to copy `/lib/modules` into the initrd.

(Arguably, make-initrd-ng should instead notice when it's working with a monolithic kernel and should skip trying to copy the contents of modules-shrunk; but *I* would argue that the empty modules-shrunk *is* sufficient notification that the kernel is monolithic, and therefore, this *is* noticing and skipping it.)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/524907
base-commit: 63437671cbf72e46771cadc827d626edaf58a3fa
