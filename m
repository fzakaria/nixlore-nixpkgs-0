From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Fri, 09 Oct 2026 14:43:40 +0000
Message-ID: <568738.rc4231344387@nixpkgs.nixlore.dev>
In-Reply-To: <568738.rc4230886086@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.rc4230886086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4231344387
X-GitHub-Login: pyrox0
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

Personally, I wanted to keep the patches as exclusively where the patch list is, with all the logic in generic.nix. If you'd like, I can separate the functions out into a `functions.nix` or similar, but to me it feels cleaner not putting the logic functions in patches.nix, even if they are related.
