From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Sat, 30 May 2026 20:38:04 +0000
Message-ID: <526068.rc3329278176@nixpkgs.nixlore.dev>
In-Reply-To: <526068.patch.baf28478fc0b@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev> <526068.patch.baf28478fc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#discussion_r3329278176
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -98,6 +98,17 @@ let
>      i: n: v:
>      "${i}${toString n} = ${v}";
>  
> +  isPrimitiveValue = v: v == null || isInt v || isBool v || isString v || isPath v || isDerivation v;

Anything against this?

```suggestion
  isPrimitiveValue = v: !isAttrs v || isDerivation v;
```
