From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Thu, 11 Dec 2025 14:08:32 +0000
Message-ID: <468166.rc2610731401@nixpkgs.nixlore.dev>
In-Reply-To: <468166.rc2594489232@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev> <468166.rc2594489232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2610731401
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -0,0 +1,46 @@
> [...]
> +      default = true;
> +      description = ''
> +        Whether users of the `wheel` group must
> +        provide a password to run commands as super user via {command}`run0`.
> +      '';
> +    };
> +
> +    enableSudoAlias = lib.mkEnableOption "make {command}`sudo` an alias to {command}`run0`.";

I extended the wrapper to error out in case any parameters are in use.

This works well for users who use `sudo` as an alias with `wheelNeedsPassword = false` and for all other cases the script explains that it's not compatible.
