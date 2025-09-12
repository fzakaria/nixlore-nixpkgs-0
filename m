From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 01:50:07 +0000
Message-ID: <440251.rc2342744963@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342456333@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342456333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342744963
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -128,6 +153,97 @@ in
> [...]
> +      };
> +
> +      ekCertLess = lib.mkOption {
> +        description = ''
> +          A switch to disable certificate verification.
> +        '';
> +        type = lib.types.nullOr lib.types.bool;
> +        default = null;

The direct effect is that the generated fapi config file does not contain a `ek_cert_less` key. The effect of not having that key at all is the same as setting its value to `false`, which means that the `tss2` cli will not work if there is no EK Cert installed, or if the installed EK Cert can't be validated. Alternatively, setting `ek_cert_less` to `true` means that the `tss2` cli will work even if there's no EK cert installed. I'm not sure what happens in that case if you have an EK cert but it can't be validated.
