From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Fri, 09 Oct 2026 13:55:58 +0000
Message-ID: <568738.rc4230886086@nixpkgs.nixlore.dev>
In-Reply-To: <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4230886086
X-GitHub-Login: britter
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

⭕ could be moved into `patches.nix`
