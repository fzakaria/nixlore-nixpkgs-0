From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 21 Dec 2025 10:23:47 +0000
Message-ID: <432529.rc2637731673@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2328714550@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2328714550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2637731673
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -479,6 +479,26 @@ in
> [...]
>  
> +    # I would prefer to have these in the "default" attr of the `services.stash.passwordFile` option
> +    # but I couldn't make it work.
> +    services.stash.passwordFile.input = mkIf (cfg.passwordFile != null) {
> +      owner = cfg.user;
> +      group = cfg.group;
> +      mode = "0400";
> +    };

i wondered if the check could instead look at other clues like the user-specified `path`, tho i imagine that might give weird recursion.
alternatively, if we cannot conditionally initialize these, we could instead consider the impact of this, i.e. whether external null-checks could be re-written to verify initialization of the secret (e.g. do we have output).
