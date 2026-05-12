From: "olantwin" <olantwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cvmfs: init at 2.13.3
Date: Tue, 12 May 2026 15:58:18 +0000
Message-ID: <519473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519473
X-GitHub-Login: olantwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [CernVM File System ](https://cernvm.cern.ch/fs/)(CVMFS) client package and NixOS module.

CVMFS is a read-only FUSE filesystem for software distribution, widely used in high-energy physics (CERN LHC experiments), astronomy, and other scientific computing domains. It provides
 a global, versioned, and de-duplicating filesystem optimised for distributing software stacks across thousands of nodes.

This PR adds:

- Package (cvmfs): Builds the CVMFS 2.13.3 client from source with patches for NixOS's non-FHS layout (hardcoded /usr/bin, /usr/lib, /sbin paths redirected to the Nix store). Three
 vendored libraries (vjson, sha3, pacparser) are built from CVMFS's bundled sources as they are unavailable or broken in nixpkgs.
- NixOS module (services.cvmfs): Declarative configuration with systemd .mount/.automount units per repository. Manages /etc/cvmfs/, public keys, the cvmfs service user, and FUSE setup.
- NixOS VM test: Verifies config generation, user creation, key installation, automount unit activation, and binary availability.

Homepage: https://cernvm.cern.ch/fs/

This is my first nixos package, so feedback very welcome! Apologies if I missed a step or for any mistakes. In personal use, the this package has been working well, so it hope it will also be useful for others!

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519473
base-commit: 3c8b62d1603c8f1252784f69804e489c382ae097
