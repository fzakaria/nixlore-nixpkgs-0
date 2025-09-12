From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 02:06:50 +0000
Message-ID: <440251.rc2342763078@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342456860@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342456860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342763078
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -128,6 +153,97 @@ in
> [...]
> +        description = ''
> +          The directory for the event log.
> +        '';
> +        type = lib.types.str;
> +        default = "/var/log/tpm2-tss/eventlog/";
> +      };
> +
> +      ekCertLess = lib.mkOption {

Yeah, it's bad. I'd never choose that name in an API I was writing from scratch, but in a thin wrapper like this I think consistency with upstream is ultimately less confusing than changing it to a "better" name.
