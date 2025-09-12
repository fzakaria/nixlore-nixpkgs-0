From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 01:36:13 +0000
Message-ID: <440251.rc2342729444@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342453062@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342453062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342729444
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -128,6 +153,97 @@ in
> [...]
> +      };
> +
> +      tcti = lib.mkOption {
> +        description = ''
> +          The TCTI interface which will be used.
> +        '';
> +        type = lib.types.str;
> +        default = "";

TCTI stands for TPM Command Transmission Interface, so yes, this is a PIN number situation, and it also bothered me a bit. However, I took the descriptions directly from the upstream [manpage for the config file](https://man.archlinux.org/man/fapi-config.5.en), and chose to prioritize consistency with upstream over my own expository preferences. If it's typical in NixOS to improve these, it would not be hard to do better.

The TCTI configuration value, which can be specified either in the fapi config, by environment variable (`TPM2TOOLS_TCTI` or `TPM2_PKCS11_TCTI`) or on the command line, is documented [here](https://tpm2-tools.readthedocs.io/en/latest/man/common/tcti/). In brief, the two most likely values are:
1. `tabrmd:bus_name=com.intel.tss2.Tabrmd` (meaning communicate with the tpm2-abrmd process over DBus)
2. `device:/dev/tpm0`  (meaning communicate directly with the /dev/tpm0 device)

The empty default means that it's not specified in the FAPI config, and will therefore be configured either by an environment variable, or if that's not set either, the default compiled into the cli. I think based on the documentation that the compiled in default is `tabrmd:bus_name=com.intel.tss2.Tabrmd`, but I'd need to check that to be sure. The default here is consistent with the default config installed by a source installation on other distros.
