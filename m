From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib: remove assertMsg, throwIf, and throwIfNot usage
Date: Sun, 31 May 2026 15:38:00 +0000
Message-ID: <524523.rc3330479968@nixpkgs.nixlore.dev>
In-Reply-To: <524523.patch.079b1a7d07b2@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev> <524523.patch.079b1a7d07b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523#discussion_r3330479968
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -108,8 +107,9 @@ in
>        # attrset spine returned by lazyDerivation does not depend on it.
>        # Instead, the individual derivation attributes do depend on it.
>        checked =
> -        throwIfNot (derivation.type or null == "derivation") "lazyDerivation: input must be a derivation."
> -          throwIfNot
> +        if (derivation.type or null != "derivation") then
> +          throw "lazyDerivation: input must be a derivation."
> +        else if

I think it would be more readable not to have the comment in between the `else if` and its condition.
