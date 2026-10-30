From: "krecony" <krecony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd/tpm2: activate PCR extension socket in initrd
Date: Fri, 30 Oct 2026 18:19:57 +0000
Message-ID: <581067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581067
X-GitHub-Login: krecony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initrd includes the PCR extension units but does not import their upstream `sockets.target.wants` link. As such, the socket is available but not started automatically. Systemd v262 introduced a change to make `systemd-cryptsetup` and `systemd-veritysetup` depend on `systemd-pcrextend.socket` being enabled during initrd (see https://github.com/systemd/systemd/issues/43909 and https://github.com/dracut-ng/dracut/pull/2776).

With `tpm2-measure-pcr=yes`, unlocking succeeds but the PCR15 measurement fails. This change enables `systemd-pcrextend.socket` in the initrd.

Validation (ran on `x86_64-linux` with systemd v262 and Lanzaboote):
- Booted with the applied change and verified PCR15 gets extended (see below)
- `nixosTests.systemd-initrd-luks-tpm2` passes

OpenAI Codex (GPT-6.1) assisted with investigation and the proposed fix. I reviewed the change, ran the test, and verified it on hardware.

## Before Fix
```
~ 
❯ cat /sys/class/tpm/tpm0/pcr-sha256/15   
0000000000000000000000000000000000000000000000000000000000000000
```
```
~ 
❯ journalctl -u systemd-cryptsetup@cryptroot.service -b0
paź 30 17:49:37 nyx systemd[1]: Starting Cryptography Setup for cryptroot...
paź 30 17:49:37 nyx systemd-cryptsetup[357]: Set cipher aes, mode xts-plain64, key size 512 bits for device /dev/disk/by-partlabel/disk-system-crypt.
paź 30 17:49:37 nyx systemd-cryptsetup[357]: Automatically discovered security TPM2 token unlocks volume.
paź 30 17:49:43 nyx systemd-cryptsetup[357]: Could not extend PCR: No such file or directory
paź 30 17:49:43 nyx systemd[1]: Finished Cryptography Setup for cryptroot.

```
## After Fix
```
~ 
❯ cat /sys/class/tpm/tpm0/pcr-sha256/15
35777F4548D8CD9FE6C05C26A2A29039E42C742AF13DD38E1FEF03800DF2C32A
```
```
~ 
❯ journalctl -u systemd-cryptsetup@cryptroot.service -b0
paź 30 18:07:22 nyx systemd[1]: Starting Cryptography Setup for cryptroot...
paź 30 18:07:22 nyx systemd-cryptsetup[357]: Set cipher aes, mode xts-plain64, key size 512 bits for device /dev/disk/by-partlabel/disk-system-crypt.
paź 30 18:07:22 nyx systemd-cryptsetup[357]: Automatically discovered security TPM2 token unlocks volume.
paź 30 18:07:27 nyx systemd[1]: Finished Cryptography Setup for cryptroot.

```
```
~ 
❯ journalctl -b0 -u systemd-pcrextend@0-1-357_358-0.service
paź 30 18:07:27 nyx systemd[1]: Started TPM PCR Measurements (PID 357/UID 0).
paź 30 18:07:27 nyx systemd-pcrextend[390]: Extended PCR index 15 with 'cryptsetup:cryptroot:fa8cda12-2723-47eb-b525-f03bedc9de5c' (banks sha256).
paź 30 18:07:27 nyx systemd[1]: systemd-pcrextend@0-1-357_358-0.service: Deactivated successfully.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581067
base-commit: 66cf75f59571cf37d74f6dd0d62acddaf9b09ff5
