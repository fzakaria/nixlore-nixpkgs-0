From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.equals: use lib imports instead of builtins
Date: Mon, 06 Apr 2026 17:55:28 +0000
Message-ID: <507317.rc3040840387@nixpkgs.nixlore.dev>
In-Reply-To: <507317.patch.03b9d66f3ded@nixpkgs.nixlore.dev>
References: <507317@nixpkgs.nixlore.dev> <507317.patch.03b9d66f3ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507317#discussion_r3040840387
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -43,9 +43,8 @@ let
>    */
>    equals =
>      let
> -      # perf: avoid lib.isFunction because system attrs are never __functor-style attrsets.
> -      removeFunctions =
> -        a: removeAttrs a (builtins.filter (n: builtins.isFunction a.${n}) (builtins.attrNames a));
> +      # System attrs are never __functor-style attrsets, so builtins.isFunction suffices.
> +      removeFunctions = a: removeAttrs a (filter (n: builtins.isFunction a.${n}) (attrNames a));

Yeah, I think having a let in a function has some small overhead.
