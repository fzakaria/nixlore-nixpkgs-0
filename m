From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 17:07:13 +0000
Message-ID: <440251.rc2344944773@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342454351@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342454351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2344944773
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -128,6 +153,97 @@ in
> [...]
> +      };
> +
> +      imaLogFile = lib.mkOption {
> +        description = ''
> +          The binary IMA measurements (Integrity Measurement Architecture).
> +        '';
> +        type = lib.types.str;
> +        default = "/sys/kernel/security/ima/binary_runtime_measurements";

I'm running a near-stock kernel from NixOS and I didn't have it. Turns out that this isn't turned on by default in NixOS.

```
$ zcat /proc/config.gz | rg CONFIG_IMA
# CONFIG_IMA is not set
# CONFIG_IMA_SECURE_AND_OR_TRUSTED_BOOT is not set
```

See [the Gentoo Wiki](https://wiki.gentoo.org/wiki/Integrity_Measurement_Architecture) and [the kernelconfig.io documentation](https://www.kernelconfig.io/config_ima?arch=x86&kernelversion=6.16.7).

According to [the tpm2-tss docs](https://github.com/tpm2-software/tpm2-tss/blob/master/doc/fapi-config.md):

> If not otherwise specified during TSS installation, the default location for the exemplary profiles is `/etc/tpm2-tss/profiles/` and `/etc/tpm2-tss/` for the FAPI configuration file. The environment variable `TSS2_FAPICONF` can be used to set an alternative pathname for the FAPI configuration file. If the system measurement files (IMA and bios) do not exist `/dev/null` will be used for `firmware_log_file` and `ima_log_file`.

So all that to say, I think this is fine default, since internally tpm2-tss will redirect it to `/dev/null` on most NixOS systems.
