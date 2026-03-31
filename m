From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sgx-psw: 2.27 -> 2.28; nixos/aesmd: update
Date: Tue, 31 Mar 2026 03:30:42 +0000
Message-ID: <505172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505172
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Upstream changes

Release notes: <https://github.com/intel/confidential-computing.sgx/releases/tag/sgx_2.28>
Diff: <https://github.com/intel/linux-sgx/compare/sgx_2.27..sgx_2.28>

- Starting SGX enclaves via a Launch Enclave provided "einittoken" is no longer supported. If you are running stock NixOS or any Linux kernel >5.10 (like 5 years old?), you are probably already using the in-kernel driver for starting enclaves that does not use the Launch Enclave.
- Upstream removes all code supporting EPID attestation. Note that IAS (Intel Attestation Services) already EOL'd EPID attestation a year ago, so EPID-based attestation in general has been non-functional for a while.

If you see journalctl logs like:
```
aesm_service[3341]: Malformed request received (May be forged for attack)
```
This probably means something is trying (and failing) to get a launch token.

### `sgx-psw` package

- use stdenv `finalAttrs` fixpoint so version is easier to override

### NixOS `aesmd` module

- following upstream, remove support for `services.aesmd.settings.whitelistUrl`
- following upstream, add new `services.aesmd.settings.qplLogLevel` option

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
GitHub: https://github.com/NixOS/nixpkgs/pull/505172
base-commit: 39b969a4b3cd146feeb7e28c5c2fef52150391cf
