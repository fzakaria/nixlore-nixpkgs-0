From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Sat, 07 Mar 2026 12:45:38 +0000
Message-ID: <497516.rc2899660813@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r2899660813
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,92 @@
> [...]
> +      description = ''
> +        Package witch is used for Solaar
> +      '';
> +    };
> +
> +    userService = {
> +      enable = mkEnableOption ''
> +        description = "Enable the solaar systemd service for each user";

Is this the correct way to use `mkEnableOption`? Keep in mind it's just a wrapper around `mkOption` with its argument being a string that gets used in the description. It should probably be `mkEnableOption = "the solaar systemd user service";` or something similar.
