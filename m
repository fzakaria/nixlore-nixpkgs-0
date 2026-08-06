From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Thu, 06 Aug 2026 05:27:33 +0000
Message-ID: <549751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reapplies the original commit that enabled CONFIG_MODULE_DECOMPRESS, as well as adds a setup hook that ensures compressed kernel modules are valid for the active kernel so that we can fail at build-time rather than run-time. In addition, out-of-tree modules that are packaged here have been fixed.

Failure in the setup hook looks like this:
```console
Executing checkModuleCompressionHook
Detected kernel modules that were not compressed with the following xz parameters "--check=crc32":
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_core.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8703b.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8723cs.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8723d.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8723de.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8723ds.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8723du.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8723x.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8812ae.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8812au.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8821a.ko.xz
  /nix/store/cncvrx340f2w5xd1k6gbwvzh1r6ih0yk-rtw88-0-unstable-2026-02-12/lib/modules/6.18.42/kernel/drivers/net/wireless/realtek/rtw88/rtw_8812a.ko.xz
...
```
I also validated that modules compressed with xz dictionary sizes larger than 1MiB can load successfully (e.g. the `xz` default of 8MiB works), and will work on all kernels that have CONFIG_MODULE_DECOMPRESS enabled, since the max dictionary size used by the kernel has not changed since the introduction of that kconfig option.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549751
base-commit: 4272e63fdd1e0774cc3d6941a29d9e4bf38777ae
