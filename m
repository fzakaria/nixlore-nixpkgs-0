From: "dot-file" <dot-file@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ly: use iniFmt.lib.types.atom in settings
Date: Sat, 18 Oct 2025 17:05:33 +0000
Message-ID: <446119.rc2442504009@nixpkgs.nixlore.dev>
In-Reply-To: <446119.rc2441687853@nixpkgs.nixlore.dev>
References: <446119@nixpkgs.nixlore.dev> <446119.rc2441687853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446119#discussion_r2442504009
X-GitHub-Login: dot-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -67,11 +67,13 @@ in
> [...]
> -          ]);
> +          attrsOf (
> +            nullOr (oneOf [
> +              str
> +              int
> +              bool
> +            ])
> +          );

Didn't know about INI atom! Much more suitable for this case
