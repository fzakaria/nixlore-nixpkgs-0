From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Fri, 08 May 2026 04:44:37 +0000
Message-ID: <517915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses multiple issues with the new `boot.zswap` config options

* Fixes the value for `boot.kernel.sysfs.module.zswap.parameters.shrinker_enabled ` not respecting the value set for `boot.zswap.shrinkerEnabled`, which prevented that value from being applied correctly (addresses [this comment](https://github.com/NixOS/nixpkgs/pull/470366#discussion_r3195571095))
* The description for `boot.zswap.zpool` states that `z3fold` was removed in Linux 6.8, but I wasn't able to corroborate that. Instead, I found that **both** zbud and z3fold were removed in Linux 6.15 ([zbud](https://github.com/torvalds/linux/commit/6df8bae8e851eacf2acf2237860213e002aba74f) and [z3fold](https://github.com/torvalds/linux/commit/58ba73e521b3d3a7a7612fc200beba1544a5100c) commits), and the entire zpool abstraction layer and configuration option were removed in 6.18 ([commit](https://github.com/torvalds/linux/commit/2ccd9fecd9163f168761d4398564c81554f636ef)). While it might be worth completely removing the `boot.zswap.zpool` option, I *think* it's a little late to do that for 26.05, and therefore would need a deprecation plan. Instead, I opted for a more permissive option. I added "z3fold" as a valid value, and added an assert that `boot.zswap.zpool == "zsmalloc"` if the kernel is >= 6.15. I also added handling to avoid specifying the zpool type in the kernel params and sysfs if the kernel is >= 6.18 to avoid any warnings or errors from the parameter being missing.
* Add an option `boot.zswap.dynamicSwap` as a bypass for the assert that checks for an entry in `swapDevices`. This is intended to address situations where the swap is handled dynamically, such as with GPT partition auto discovery (suggested by [this comment](https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-4225593994)) and using the swapspace service (replacing #517619). Setting this value to true only causes the assert to pass, and is intended as a mechanism for configs to bypass the check if they know a swap will be present. The default value exclusively checks if swapspace is enabled, as swapspace ensures that swap files should be generated, whereas enabling GPT partition auto discovery only adds a swap if a swap partition already exists. This default can be adjusted for other potential sources of dynamic swap devices, but these are the two I'm aware of.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517915
base-commit: b884c65066d2eaa81f4005afe8ed9936e3bcfac6
