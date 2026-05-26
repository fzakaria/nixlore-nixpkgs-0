From: "Hayao0819" <Hayao0819@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sgx-psw: 2.27 -> 2.29; nixos/aesmd: update
Date: Tue, 26 May 2026 15:15:52 +0000
Message-ID: <524479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524479
X-GitHub-Login: Hayao0819
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `sgx-psw` to the [latest 2.29 release](https://github.com/intel/confidential-computing.sgx/releases/tag/sgx_2.29).

Release notes:
- 2.28: <https://github.com/intel/confidential-computing.sgx/releases/tag/sgx_2.28>
- 2.29: <https://github.com/intel/confidential-computing.sgx/releases/tag/sgx_2.29>

Diff: <https://github.com/intel/linux-sgx/compare/sgx_2.27..sgx_2.29>

### `sgx-psw` package

- Bump version, source hash, and DCAP submodule (1.24 → 1.26).
- Switch the source repo to `intel/confidential-computing.sgx` (the repo was renamed; the old `intel/linux-sgx` URL still redirects, but the new name is canonical).
- Refresh `disable-downloads.patch` against the 2.29 `Makefile` (`preparation` target now uses `.sgx_patched` guards and adds a `wasm-micro-runtime` step).
- Trim `cppmicroservices-compat.patch`: 2.29 officially supports CMake 4+ so the `cmake_minimum_required` bumps are no longer needed, and upstream added `<cstdint>` to `BundleEvent.h` / `FrameworkEvent.h`. `AnyMap.h` and `ServiceEvent.h` still need it for GCC 15.
- Fix the DCAP version check in `postUnpack`: DCAP 1.26's `download_prebuilt.sh` constructs the filename from a `dcap_version=` shell variable rather than embedding the literal `prebuilt_dcap_X.YZ.tar.gz` string, so the existing literal grep no longer matches.

### NixOS `aesmd` module

Upstream removed the Launch Enclave and EPID attestation in 2.28; the changes here are required for the service to work against `sgx-psw` ≥ 2.28.

- Drop `services.aesmd.settings.whitelistUrl` (the Launch Enclave is gone and there is no whitelist to honour).
- Restrict `services.aesmd.settings.defaultQuotingType` to `ecdsa_256` (EPID quoting types were removed upstream).
- Add `services.aesmd.settings.qplLogLevel` (new upstream option).
- Replace the `ExecStartPre` `install … white_list_cert_to_be_verify.bin` with `mkdir -p /var/opt/aesmd/data`, since the cert file is no longer shipped.

### Notes

- This overlaps with the still-open #505172 (2.27 → 2.28 by @phlip9). Once either lands the other will need a quick rebase. I went directly to 2.29 because the deltas between 2.28 and 2.29 are small (CMake 4+/GCC 15 support, Protobuf 33.4, security flags).

### Testing

- Built `sgx-psw` on x86_64-linux from scratch (Nix 2.33).
- `aesm_service` launches and prints usage.
- `nix-build -A nixosTests.aesmd` passes end-to-end (data-dir, aesm.conf, socket perms, quote-provider specialisation).

### Disclosure

This change was prepared with the assistance of Claude Code (an LLM-based coding tool). I reviewed every line of the diff, ran the package build and the NixOS test myself, and verified the upstream release notes and `download_prebuilt.sh` shape by hand. Per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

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
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524479
base-commit: bede774ba2640e0f3f914c0270cc15496fa2b1c1
