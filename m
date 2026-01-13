From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Tue, 13 Jan 2026 04:36:38 +0000
Message-ID: <465906.rc2684784771@nixpkgs.nixlore.dev>
In-Reply-To: <465906.rc2674253418@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.rc2674253418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2684784771
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -166,20 +190,33 @@ in
> [...]
> +            lib.nameValuePair file {
> +              source = "${cfg.passwordFilesLocation}/${file}";
> +              mode = "direct-symlink";
> +            }
> +          ) passwordFiles
> +        )
> +      else
> +        { };

Last time I tried a `mkMerge` and it failed with a weird type error, but looks like that just might've been from not wrapping each of the calls entirely in parentheses. Did it now, tests pass..
