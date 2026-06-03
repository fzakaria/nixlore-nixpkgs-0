From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Wed, 03 Jun 2026 01:02:03 +0000
Message-ID: <526068.rc3345336044@nixpkgs.nixlore.dev>
In-Reply-To: <526068.patch.baf28478fc0b@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev> <526068.patch.baf28478fc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#discussion_r3345336044
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -98,6 +99,16 @@ let
> [...]
> +    v:
> +    v == null
> +    || isInt v
> +    || isBool v
> +    || isString v
> +    || isPath v
> +    || isDerivation v
> +    || (isList v && all isString v);

```suggestion
    || (isList v && all isPrimitive v);
```

This would get it to work for all but the qqq case.
