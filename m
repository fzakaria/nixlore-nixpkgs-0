From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Wed, 10 Jun 2026 14:48:13 +0000
Message-ID: <526068.rc3389280517@nixpkgs.nixlore.dev>
In-Reply-To: <526068.patch.baf28478fc0b@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev> <526068.patch.baf28478fc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#discussion_r3389280517
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -98,54 +98,87 @@ let
> [...]
>        toOption indent n (yesOrNo v)
>      else if isString v then
>        toOption indent n v
>      else if isList v then
> -      if all isString v then
> -        toOption indent n (concatStringsSep " " v)
> +      if all isPrimitive v then
> +        toOption indent n (concatStringsSep " " (map toString v))

Needs yesOrNo for booleans. I would extract the primitive value formatting code into a separate function that you use here and in the non-list case and then you should be able to simplify formatKeyValue a lot
