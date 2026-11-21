From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux/common-config: enable dm-verity FEC and root hash signatures
Date: Sat, 21 Nov 2026 04:38:35 +0000
Message-ID: <591152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591152
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables dm-verity forward error correction and root hash signature verification in the default kernel config:

- `DM_VERITY_FEC`: dm-verity can repair corrupted blocks from error correction data, e.g. `fec-device=` in `veritytab` or `veritysetup --fec-device`.
- `DM_VERITY_VERIFY_ROOTHASH_SIG`: the kernel checks a PKCS#7 signature of the root hash when the dm-verity table provides one, e.g. signed Verity partitions from `systemd-repart` or `root-hash-signature=` in `veritytab`.
- `DM_VERITY_VERIFY_ROOTHASH_SIG_SECONDARY_KEYRING`: those signatures can be checked against the secondary trusted keyring, which includes MOK certificates on 6.4+.

On 6.11+, `DM_VERITY_VERIFY_ROOTHASH_SIG_PLATFORM_KEYRING` keeps its upstream default, which follows the secondary keyring option and is `y`. Stock kernels can then verify root hash signatures against keys enrolled in UEFI `db` under Secure Boot.

On 6.12+, IPE policies can also use the `dmverity_signature` property.

dm-verity tables without FEC data or a signature work as before.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Built `kernel.configfile` with no unused or mismatched options for `linuxPackages_{6_1,6_6,6_12,6_18,7_3,latest,testing,zen,xanmod_latest,xanmod_stable}` on x86_64-linux and `pkgsCross.aarch64-multiplatform.linuxPackages_{6_1,6_6,6_12,6_18,7_3,testing}`.
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591152
base-commit: df67eefca15c2b0d6abc1d2066b941ca6aae2489
