From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-flakes: Accept URL-like flakerefs in nix.registry options
Date: Wed, 01 Jul 2026 12:09:29 +0000
Message-ID: <537397.rc3505731125@nixpkgs.nixlore.dev>
In-Reply-To: <537397.patch.24cf197e3f21@nixpkgs.nixlore.dev>
References: <537397@nixpkgs.nixlore.dev> <537397.patch.24cf197e3f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537397#discussion_r3505731125
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
> @@ -55,24 +58,22 @@ in
> [...]
>                    '';
> +                  apply = maybeParseFlakeRef;
>                  };
>                  flake = mkOption {
>                    type = types.nullOr types.attrs;
>                    default = null;
> -                  example = literalExpression "nixpkgs";
> +                  example = literalExpression "inputs.nixpkgs";

For me it was not obvious that it refers to nixpkgs from flake inputs, so I also changed this.
