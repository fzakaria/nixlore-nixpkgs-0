From: "dwaris" <dwaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot.initrd.clevis: embeds ZFS JWE into initrd, conflicting with PCR4 sealing
Date: Mon, 07 Sep 2026 17:24:50 +0000
Message-ID: <523221.c5573920660@nixpkgs.nixlore.dev>
In-Reply-To: <523221@nixpkgs.nixlore.dev>
References: <523221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523221#issuecomment-5573920660
X-GitHub-Login: dwaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, yes, sealing the JWE against the current initrd's PCR 4 creates a circular dependency: copying that `.jwe` into the initrd alters the hash, meaning PCR 4 will never match on the next boot.

The location where the secret lives is the reason PCR 4 works for LUKS but breaks for ZFS:
  - **LUKS**: `systemd-cryptenroll` stores the TPM token in the LUKS header on the partition (outside the initrd).
  - **ZFS**: has no on-disk header, so the secret must live inside the initrd itself.

If you are already using Secure Boot (via Lanzaboote), you don't actually need PCR 4:
  - PCR 7 validates that Secure Boot is active with your enrolled keys.
  - The UEFI stub enforces signature validation and refuses to execute anything modified or unsigned.

The solution is to simply drop PCR 4. I personally only use `0, 7, 15`, but 1, 2 and 3 should work fine.

You can also include PCR 15 to prevent root users or processes from decrypting the `.jwe` and reading your disk key after boot, but then you need to add something like this:

```nix
systemd.services.tpm-pcr15-invalidation = {
  description = "Invalidate PCR 15 to lock disk keys away";
  wantedBy = ["multi-user.target"];
  serviceConfig = {
    Type = "oneshot";
    RemainAfterExit = true;
    ExecStart = "${pkgs.tpm2-tools}/bin/tpm2_pcrextend 15:sha256=0000000000000000000000000000000000000000000000000000000000000000";
  };
};
```
