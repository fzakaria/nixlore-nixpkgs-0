From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/clevis: unattended encrypted volume unlock fails
Date: Fri, 04 Dec 2026 15:19:51 +0000
Message-ID: <597540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597540
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Clevis module fails unattended unlock due to missing tools.

After upgrading from NixOS 26.05 (Clevis 22) to 26.11 (Clevis 24), my encrypted ZFS root started prompting for its passphrase at boot. The existing token's policy still matches SHA-256 PCRs 0, 5 and 7. Clevis fails before it can evaluate that policy.

### Steps to reproduce

1. Start with a ZFS root on pool `zpool` that unlocks with an existing PCR-bound Clevis TPM2 token.
2. Build NixOS 26.11 with this configuration and the same token:

   ```nix
   boot.initrd.systemd.enable = true;
   boot.initrd.clevis = {
     enable = true;
     devices.zpool.secretFile = ./zpool-tpm2.jwe;
   };
   ```

3. Boot that generation. After entering the fallback passphrase, run `journalctl -b -u zfs-import-zpool.service`.

### Expected behaviour

When the selected PCRs match, the initrd should unseal the existing token and unlock ZFS without prompting.

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/w6nzycl9qavx892m524hwplr0rzhzn59-clevis-24/bin/clevis-decrypt-tpm2: line 43: tpm2_startauthsession: command not found
Unsealing jwk from TPM failed!
Key load error: encryption failure
```

### Additional context

Clevis 24 starts a policy session with `tpm2_startauthsession`, then calls `tpm2_policypcr` before unsealing. Both executables are missing from the [module's initrd file list](https://github.com/NixOS/nixpkgs/blob/dd3cfcafd3168dacca0c76edcb40f60247041ade/nixos/modules/system/boot/clevis.nix#L85-L96).

This local workaround adds the two missing files:

```nix
boot.initrd.systemd.storePaths = [
  "${pkgs.tpm2-tools}/bin/tpm2_startauthsession"
  "${pkgs.tpm2-tools}/bin/tpm2_policypcr"
];
```

With `swtpm` and a disposable PCR-bound token, Clevis in the extracted original initrd reproduced the boot error. Clevis in the rebuilt initrd decrypted the same token.

OpenAI Codex assisted with diagnosis, ran the initrd comparison using bubblewrap and swtpm, and drafted this report.

### System metadata

- system: `x86_64-linux`
- host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
- multi-user: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- affected channel: `nixos-26.11`
- nixpkgs: `/nix/store/13yr0nvhaqg4ary9wc90xd2vkdn7ms7y-nixos-26.11/nixos`

### Notify maintainers

@JulienMalka @camillemndn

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597540
