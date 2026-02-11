From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Wed, 11 Feb 2026 09:27:26 +0000
Message-ID: <489368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

Update the `sgx-psw` package to the [latest 2.27 release](https://github.com/intel/linux-sgx/releases/tag/sgx_2.27).

+ Diff: <https://github.com/intel/linux-sgx/compare/sgx_2.25..sgx_2.27>
+ Changelog (2.26): <https://github.com/intel/linux-sgx/releases/tag/sgx_2.26>
+ Changelog (2.27): <https://github.com/intel/linux-sgx/releases/tag/sgx_2.27>

Fix the `aesmd` service, which broke with the update to `systemd-v257` (https://github.com/NixOS/nixpkgs/pull/356818).

Update the `sgx-azure-dcap-client` to [1.13.0 (pre-release)](https://github.com/microsoft/Azure-DCAP-Client/commit/839ac4a2acc11b90cb91a483fcfc0cf7ae6a75c7), which uses the new v4 Intel PCCS API as [the prior v2 and v3 API versions are EOL on 2026-04-30](https://community.intel.com/t5/Intel-Software-Guard-Extensions/Intel-PCS-API-versions-2-and-3-EOL-Date-Extended-to-April-30/td-p/1704170).

If possible, it would be nice to backport this to release-25.11, as `sgx-psw`/`aesmd` are currently broken on that release.

**Previous update PRs:**

- 2.25 -> 2.26 (unmerged): https://github.com/NixOS/nixpkgs/pull/420079
- 2.24 -> 2.25: https://github.com/NixOS/nixpkgs/pull/353041

**Quick Glossary:**

- **Intel SGX** is a Confidential Computing technology for running hardware-isolated enclaves and confidential VMs (Intel TDX) on Intel server CPUs alongside an untrusted hypervisor/Linux/userspace software stack.
- `sgx-psw` (Platform SoftWare) provides the `aesmd` service (Architecture Enclave Service Manager Daemon), which simplifies running enclaves and getting remote attestation quotes.

**Testing:**

These changes were tested on an SGX-enabled Azure gen2 VM (DCSv3) running NixOS.

## Run against real SGX hardware

Make sure you're running on a recent x86-64 Intel CPU, against a somewhat recent kernel with the in-tree kernel SGX driver (any NixOS config in the last few years should cover this).

Check the hardware and kernel setup:
```bash
$ journalctl --boot --dmesg --grep=sgx
kernel: sgx: EPC section 0x2c0000000-0x3bfffffff
```
In your NixOS `configuration.nix`, add something like:
```nix
  services.aesmd = {
    enable = true;
    # Include this if you're running on Azure
    quoteProviderLibrary = pkgs.sgx-azure-dcap-client;
  };
```
After a `nixos-rebuild switch`, check that the devices are configured and the `aesmd` service is running:
```bash
$ find /dev -name "*sgx*" -ls
 83      0 crw-rw----   1 root     sgx_prv   10, 126 May  8 17:21 /dev/sgx_provision
 84      0 crw-rw----   1 root     sgx       10, 125 May  8 17:21 /dev/sgx_enclave
400      0 drwxr-xr-x   2 root     root           80 May  8 17:21 /dev/sgx

$ systemctl status aesmd.service
● aesmd.service - Intel Architectural Enclave Service Manager
     Loaded: loaded (/etc/systemd/system/aesmd.service; enabled; preset: ignored)
     Active: active (running) since Wed 2026-02-11 08:52:20 UTC; 30min ago
 Invocation: 57a4f266b02b42c0a1d26cf3e7b3e8fa
    Process: 2170 ExecStartPre=/nix/store/d5p50m46spz9074r84yj4pmilm4x1z3g-copy-aesmd-data-files.sh (code=exited, status=0/SUCCESS)
   Main PID: 2185 (aesm_service)
         IP: 16.9K in, 3K out
         IO: 0B read, 16K written
      Tasks: 4 (limit: 38481)
     Memory: 4.5M (peak: 4.9M)
        CPU: 369ms
     CGroup: /system.slice/aesmd.service
             └─2185 /nix/store/fs5zwavky3hlq0bhwhgylxq7zcy1jf1q-sgx-psw-2.27.100.1/aesm/aesm_service --no-daemon

Feb 11 08:52:20 lexe-dev aesm_service[2185]: epid_quote_service_bundle_name:2.0.0
Feb 11 08:52:20 lexe-dev aesm_service[2185]: le_launch_service_bundle_name:2.0.0
Feb 11 08:52:20 lexe-dev aesm_service[2185]: linux_network_service_bundle_name:2.0.0
Feb 11 08:52:20 lexe-dev aesm_service[2185]: pce_service_bundle_name:2.0.0
Feb 11 08:52:20 lexe-dev aesm_service[2185]: quote_ex_service_bundle_name:2.0.0
Feb 11 08:52:20 lexe-dev aesm_service[2185]: system_bundle:4.0.0
Feb 11 08:52:20 lexe-dev aesm_service[2185]: Failed to set logging callback for the quote provider library.
Feb 11 08:52:20 lexe-dev aesm_service[2185]: The server sock is 0x55facb02fa40
Feb 11 08:53:01 lexe-dev aesm_service[2185]: InKernel LE loaded
Feb 11 08:53:01 lexe-dev aesm_service[2185]: Azure Quote Provider: libdcap_quoteprov.so [INFO]: Debug Logging Enabled

$ ls -l /var/run/aesmd/aesm.socket
srwxrwxrwx 1 aesmd sgx 0 Jun 26 00:19 /var/run/aesmd/aesm.socket
```
Run a test enclave that exercises remote attestation:
```bash
$ nix run -L github:lexe-app/lexe-public#run-sgx-test
Ensure SGX platform primitives work (sealing, attestation, etc)
machine_id: e6f7d35736746f205a71551771263b86
measurement: eac7ec70f2de593d368f4e56622a0cd9121299ea8d423a55d687c5fbaccb7444

SEALING
seal('label', 'my data') := 4c00000004000100000000000e0e100fffff010000000000000000000700000000000000e70000000000000056fb656bd71b051ba6a95a9a9e6f35a65954215f4cdbda2fae2ad4edff95ceff000000001700000018330baa813a2b8cb80a351935551f1ffb4f1da134714a

REMOTE ATTESTATION
fake pubkey we're attesting to: 4545454545454545454545454545454545454545454545454545454545454545
SGX DER-serialized evidence:
quote: 03000200000000000b00..4452d2d2d2d2d0a00

SGX enclave Report:
measurement: eac7ec70f2de593d368f4e56622a0cd9121299ea8d423a55d687c5fbaccb7444
mrsigner: 9affcfae47b848ec2caf1c49b4b283531e1cc425f93582b36806e52a43d78d1a
reportdata: 45454545454545454545454545454545454545454545454545454545454545450000000000000000000000000000000000000000000000000000000000000000
attributes: Attributes { flags: INIT | MODE64BIT, xfrm: 231 }
miscselect: (empty)
cpusvn: 10101110ffff01000000000000000000
isvsvn: 0
isvsvn: 0
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489368
base-commit: 0248ab53b2b5a07fc7640a212c9fb22bb03ab86b
