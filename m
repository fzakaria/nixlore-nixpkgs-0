From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Tue, 02 Jun 2026 05:15:58 +0000
Message-ID: <526979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps vmlinux-to-elf to 1.3.6 and also adds support for building the optional gui app.

vmlinux-to-elf relies on a new python module minilzo that I've added. It also has a hard dependency on peewee 4.x, which is not backwards compatible with 3.x and breaks some dependencies, so I've added a peewee4 package for now.

I'm not sure why minilzo on python313 is failing according to nixpkgs-review? Seems fine locally.
```bash
❯ nix-build -A python313Packages.minilzo
/nix/store/kqzlzh15y6gjgjw3d3scdqxgkqqc33ln-python3.13-minilzo-1.2
❯ ls /nix/store/kqzlzh15y6gjgjw3d3scdqxgkqqc33ln-python3.13-minilzo-1.2/lib/python3.13/site-packages
__pycache__                               minilzo-1.2.dist-info
_minilzo.cpython-313-x86_64-linux-gnu.so  
minilzo.py
```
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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/526979
base-commit: fa45202b90a351983649116adb577827b2a9a679
