From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 01:44:16 +0000
Message-ID: <440251.rc2342738727@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342455597@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342455597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342738727
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -128,6 +153,97 @@ in
> [...]
> +      };
> +
> +      ekFingerprint = lib.mkOption {
> +        description = ''
> +          The fingerprint of the endorsement key.
> +        '';
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;

No, `null` means that you have chosen not to specify the fingerprint you're expecting the endorsement key to have. You could still have an endorsement key, it just wouldn't get checked to see if it's fingerprint matches a particular value before getting used.
