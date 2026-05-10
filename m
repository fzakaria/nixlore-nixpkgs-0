From: "ScoreUnder" <ScoreUnder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix double xprofile sourcing
Date: Sun, 10 May 2026 22:03:59 +0000
Message-ID: <432404.rc3215595002@nixpkgs.nixlore.dev>
In-Reply-To: <432404.rc3178356694@nixpkgs.nixlore.dev>
References: <432404@nixpkgs.nixlore.dev> <432404.rc3178356694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432404#discussion_r3215595002
X-GitHub-Login: ScoreUnder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -64,6 +64,31 @@ let
> [...]
> +    }
> +
> +    ${optionalString
> +      (!config.services.displayManager.logToJournal && config.services.displayManager.logToFile)
> +      ''
> +        exec > ~/.xsession-errors 2>&1
> +      ''
> +    }

It's partly habit (re choice of redirection syntax) and partly wanting to avoid a tee subprocess hanging around when it's not needed
