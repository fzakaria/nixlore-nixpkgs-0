From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Mon, 12 Oct 2026 08:20:48 +0000
Message-ID: <568738.rc4245958480@nixpkgs.nixlore.dev>
In-Reply-To: <568738.rc4230886086@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.rc4230886086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4245958480
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -97,11 +80,56 @@ let
> [...]
> +      [
> +        (p.func or /${p.path}/patches/${name})
> +      ];
> +
> +  # `patches` builder
> +  # Does not encode any logic for `headless` or `enableGtk` so any patches relying on that
> +  # should concat to this list below instead
> +  patchesForVersion = lib.concatAttrValues (builtins.mapAttrs findApplicable allPatches);

I agree with pyrox here, I think `patches.nix` would be best kept as exclusively the patches themselves. As a bonus, it avoids needing to pass extra variables in from `generic.nix`'s call.
