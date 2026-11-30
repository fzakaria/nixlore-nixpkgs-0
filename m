From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.tp_smapi: install module through modules_install
Date: Mon, 30 Nov 2026 13:07:11 +0000
Message-ID: <595556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595556
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sp_smapi fails to install on 26.11, due to `.ko.cer` files not being generated.
```
building '/nix/store/qvdzvdmva3a5nhgh0xhk6vsnz139h8h5-linux-6.18.65-modules.drv'...
error: builder for '/nix/store/qvdzvdmva3a5nhgh0xhk6vsnz139h8h5-linux-6.18.65-modules.drv' failed with exit code 123;
       last 5 log lines:
       > created 151 symlinks in user environment
       > kernel version is 6.18.65
       > cat: kernel/drivers/firmware/tp_smapi.ko.cer: No such file or directory
       > cat: kernel/drivers/firmware/thinkpad_ec.ko.cer: No such file or directory
       > cat: kernel/drivers/firmware/hdapsd.ko.cer: No such file or directory
       For full logs, run 'nix log /nix/store/qvdzvdmva3a5nhgh0xhk6vsnz139h8h5-linux-6.18.65-modules.drv'.
error: 1 dependencies of derivation '/nix/store/wa4yn6sjl0zv2qay09ns7pkxmwgfrz2s-nixos-system-x220-26.11-2517139-dirty-2026-11-29.2052Z.drv' failed to build
```
This updates the sp_smapi package to use `modules_install`, which generates the missing `.ko.cer` files and allows the drivers to be used with nixos 26.11.
```
❱ nix build --file . linuxPackages.tp_smapi ; tree result/
result/
└── lib
    └── modules
        └── 6.18.65
            └── kernel
                └── drivers
                    └── firmware
                        ├── hdaps.ko.cer
                        ├── hdaps.ko.xz
                        ├── thinkpad_ec.ko.cer
                        ├── thinkpad_ec.ko.xz
                        ├── tp_smapi.ko.cer
                        └── tp_smapi.ko.xz
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (_sp_smapi is only relevant for x86/i686_)
  - [ ] aarch64-darwin (_sp_smapi is only relevant for x86/i686_)
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595556
base-commit: ca754bde9277dab4f3f654a09eea3d45e573f69d
