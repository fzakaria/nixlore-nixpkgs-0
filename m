From: "Akarithos" <Akarithos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/boot.initrd.clevis: embeds ZFS JWE into initrd, conflicting with PCR4 sealing
Date: Sat, 23 May 2026 03:36:52 +0000
Message-ID: <523221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523221
X-GitHub-Login: Akarithos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I am trying to use NixOS `boot.initrd.clevis` to auto-unlock a ZFS native-encrypted root pool with a TPM2-sealed Clevis JWE.

The system uses:

- systemd initrd
- ZFS native encryption for the root pool (`rpool`)
- Lanzaboote secure boot
- `boot.initrd.clevis`
- TPM2 sealing with Clevis
- PCRs including PCR4

The current NixOS ZFS/Clevis integration places the JWE in the initrd as `/etc/clevis/rpool.jwe`, then the generated ZFS import service runs roughly:
```sh
clevis decrypt < /etc/clevis/rpool.jwe | zfs load-key -L prompt rpool || true
```
This works for putting the JWE into the unlock path, but appears to conflict with PCR4 sealing.

If I seal the JWE against PCRs including PCR4, then include that JWE in the initrd, the JWE itself changes the initrd contents.

Lanzaboote's measured boot documentation says PCR4 is the most important measurement because it covers the bootloader and Lanzaboote stub, and the stub verifies the hashes of the initrd, kernel, and cmdline. That makes sense, but it also seems to mean that a Clevis JWE embedded into the initrd becomes part of the boot state that PCR4 is intended to cover.

This means the current NixOS `boot.initrd.clevis` ZFS integration appears incompatible with Lanzaboote's recommended PCR4 measured-boot policy when using Clevis' static TPM2 PCR sealing.

So the loop appears to be:
```
create rpool.jwe sealed to current PCR4
  -> include rpool.jwe in initrd
  -> initrd changes
  -> boot artifact / measured boot state changes
  -> PCR4 changes
  -> rpool.jwe no longer decrypts
```
I observed this in practice: after re-wrapping the JWE and rebuilding, the next boot still fell back to the passphrase prompt. Comparing PCR values showed PCR4 changed while the other selected PCRs stayed stable.

If I understand correctly, this is not a ZFS encryption failure and not a Lanzaboote secure boot failure. The issue is that the sealed blob is itself part of what PCR4 measures.

### Steps to reproduce

1. Configure a NixOS system with systemd initrd, Lanzaboote, and a ZFS native-encrypted root pool.

2. Enable ZFS credential prompting:

    ```nix
    boot.zfs.requestEncryptionCredentials = [ "rpool" ];
    ```
3. Enable Clevis for the root pool:
```
    boot.initrd.clevis = {
      enable = true;
      devices.rpool.secretFile = ./clevis/rpool.jwe;
    };
```
4. Create sealed/rpool.jwe by sealing the ZFS passphrase with Clevis against TPM2 PCRs including PCR4, for example:
```
    systemd-ask-password "rpool passphrase: " | tr -d '\n' \
      | clevis encrypt tpm2 \
          '{"pcr_ids":"0,1,2,3,4,7","pcr_bank":"sha256"}' \
      > clevis/rpool.jwe
```
5. Rebuild and install the bootloader.
6. Reboot.
7. Observe that automatic unlock fails and the system falls back to the ZFS passphrase prompt.
8. Compare PCR values before and after the rebuild/reboot cycle. In my case PCR4 changed while the other selected PCRs stayed stable.

### Expected behaviour

I am not sure what the correct NixOS abstraction should be, but I think the current limitation should either be documented or handled explicitly.

Expected behavior could be one of:

- (preferred) support a way for ZFS/Clevis initrd unlock to consume a sealed blob that is not itself embedded into the measured initrd artifact, or
- document that `boot.initrd.clevis` embeds the JWE into the initrd and therefore is not suitable for static PCR4 sealing, or
- point users toward another supported integration for ZFS native encryption with TPM/PCR4 measured boot.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Related material I found while investigating:

- Clevis TPM2 static PCR policy brittleness / authorized policies:
  https://github.com/latchset/clevis/issues/121

- OpenZFS discussion of `systemd-creds` / `LoadCredentialEncrypted=` with `zfs load-key -L file://$CREDENTIALS_DIRECTORY/...`:
  https://github.com/openzfs/zfs/issues/15186

- Lanzaboote measured boot supports PCR4 through `systemd-pcrlock`, but the documented integration is for LUKS2, not ZFS native encryption:
  https://github.com/nix-community/lanzaboote/blob/master/docs/how-to-guides/enable-measured-boot.md
  https://github.com/nix-community/lanzaboote/pull/564

I may be looking in the wrong place, so I would appreciate pointers on whether this belongs in the NixOS ZFS module, the NixOS Clevis module, OpenZFS, Clevis, or Lanzaboote.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.90, NixOS, 25.11 (Xantusia), 25.11.20260518.687f05a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/0mrdxm84242xz3anvbrvdllp3p24b1jy-source`

### Notify maintainers

@julienmalka @camillemndn

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523221
