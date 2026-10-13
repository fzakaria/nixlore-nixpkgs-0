From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildUBoot: skip dts/upstream substitution on U-Boot < 2024.07
Date: Tue, 13 Oct 2026 02:33:51 +0000
Message-ID: <573454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573454
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix issue when upstream not exist :
```
error: Cannot build '/nix/store/2blsxhdhvbcmq9nxzdxf021n1j3njgsg-uboot-k3_defconfig-riscv64-unknown-linux-gnu-2022.10-k3-br-v1.0.y.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hyjghkjrvgvz8sjyllax24nq8jp9y2hy-uboot-k3_defconfig-riscv64-unknown-linux-gnu-2022.10-k3-br-v1.0.y
       Last 25 log lines:
       > scripts/setlocalversion: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/decodecode: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/Lindent: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/show-gnu-make: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/spdxcheck.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/090l4761czmzlad6q1x366kfn0w1z014-python3-3.14.7-env/bin/python3"
       > scripts/documentation-file-ref-check: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8g4dmf7l8q1mf9w4wfmlcl8gvdgmhb8v-perl-5.42.3/bin/perl"
       > scripts/check-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/get_maintainer.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8g4dmf7l8q1mf9w4wfmlcl8gvdgmhb8v-perl-5.42.3/bin/perl"
       > scripts/gcc-stack-usage.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/cleanpatch: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8g4dmf7l8q1mf9w4wfmlcl8gvdgmhb8v-perl-5.42.3/bin/perl -w"
       > scripts/build.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash -e"
       > scripts/build-whitelist.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/mkmakefile: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/kernel-doc: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8g4dmf7l8q1mf9w4wfmlcl8gvdgmhb8v-perl-5.42.3/bin/perl"
       > scripts/config: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
       > scripts/coccicheck: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
       > scripts/mailmapper: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/090l4761czmzlad6q1x366kfn0w1z014-python3-3.14.7-env/bin/python3"
       > scripts/checkstack.pl: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/8g4dmf7l8q1mf9w4wfmlcl8gvdgmhb8v-perl-5.42.3/bin/perl"
       > scripts/event_dump.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/090l4761czmzlad6q1x366kfn0w1z014-python3-3.14.7-env/bin/python3"
       > scripts/kconfig/streamline_config.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8g4dmf7l8q1mf9w4wfmlcl8gvdgmhb8v-perl-5.42.3/bin/perl"
       > scripts/kconfig/gconf-cfg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/kconfig/qconf-cfg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/kconfig/merge_config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > scripts/kconfig/mconf-cfg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
       > substitute(): ERROR: file 'dts/upstream/Makefile' does not exist
       For full logs, run:
         nix log /nix/store/2blsxhdhvbcmq9nxzdxf021n1j3njgsg-uboot-k3_defconfig-riscv64-unknown-linux-gnu-2022.10-k3-br-v1.0.y.drv
error: Cannot build '/nix/store/6ca4vfnm2m4krasfbv1kjkr1yx46i2va-nixos-image-sd-card-26.11pre1090327.7fd4004d0511-riscv64-linux-sd-card-26.11pre1090327.7fd4004d0511-riscv64-linux-bpi-sm10.img-riscv64-unknown-linux-gnu.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/361mh9spchmkh8zvnvf0568wv45gmv3k-nixos-image-sd-card-26.11pre1090327.7fd4004d0511-riscv64-linux-sd-card-26.11pre1090327.7fd4004d0511-riscv64-linux-bpi-sm10.img-riscv64-unknown-linux-gnu
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573454
base-commit: 657926691fa18144c4eafa4a0b2613faf9351ceb
