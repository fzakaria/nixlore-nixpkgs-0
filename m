From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix double xprofile sourcing
Date: Sun, 03 May 2026 15:49:17 +0000
Message-ID: <432404.rc3178356694@nixpkgs.nixlore.dev>
In-Reply-To: <432404.patch.6c4e9c1ad165@nixpkgs.nixlore.dev>
References: <432404@nixpkgs.nixlore.dev> <432404.patch.6c4e9c1ad165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432404#discussion_r3178356694
X-GitHub-Login: jfly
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

I don't understand why this code looks different from the old code (which did this: `exec &> >(tee ~/.xsession-errors)`.
