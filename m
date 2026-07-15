From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: Refactor with an eye for performance
Date: Wed, 15 Jul 2026 13:26:35 +0000
Message-ID: <525094.rc3587623497@nixpkgs.nixlore.dev>
In-Reply-To: <525094.patch.a8f2c63a09a4@nixpkgs.nixlore.dev>
References: <525094@nixpkgs.nixlore.dev> <525094.patch.a8f2c63a09a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525094#discussion_r3587623497
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -558,15 +565,25 @@ let
> [...]
> -      ];
> +      autoOrderRules =
> +        let
> +          removeName = flip removeAttrs [ "name" ];
> +        in
> +        rules:
> +        listToAttrs (
> +          map

Could we inline this `map` and `imap` to a single `imap`?
