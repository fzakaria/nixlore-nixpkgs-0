From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ly: use iniFmt.lib.types.atom in settings
Date: Sat, 18 Oct 2025 06:33:50 +0000
Message-ID: <446119.rc2441687853@nixpkgs.nixlore.dev>
In-Reply-To: <446119.patch.a0fd4f4de883@nixpkgs.nixlore.dev>
References: <446119@nixpkgs.nixlore.dev> <446119.patch.a0fd4f4de883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446119#discussion_r2441687853
X-GitHub-Login: h7x4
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

It looks like the config accepts floats as well: https://github.com/fairyglade/ly/blob/52d29bbd47ee00d01415bc40c2d2b0fd91bb1e48/res/config.ini#L186

How about

```suggestion
          attrsOf iniFmt.lib.types.atom;
```
