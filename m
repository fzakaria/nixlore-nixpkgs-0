From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 17 Dec 2025 23:05:19 +0000
Message-ID: <446307.rc2628925405@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384103535@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384103535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2628925405
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,9 +63,99 @@ in
> [...]
> +
> +    settings = lib.mkOption {
> +      description = ''
> +        Config options for the main config file.
> +      '';
> +      type = lib.types.submodule {
> +        options = {
> +          general = lib.mkOption {

> - Instead of using static paths (defined in local variables), we could use the paths defined in config_paths (setting default values)
>    - This would be in my opinion a better solution than the other one

Yeah, that sounds better. I agree.
