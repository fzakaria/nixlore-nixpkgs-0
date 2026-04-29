From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various: oddball performance improvements for key functions
Date: Wed, 29 Apr 2026 10:43:40 +0000
Message-ID: <514494.rc3160334751@nixpkgs.nixlore.dev>
In-Reply-To: <514494@nixpkgs.nixlore.dev>
References: <514494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514494#discussion_r3160334751
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1169,12 +1169,7 @@ in
> [...]
>    */
> -  mirrorFunctionArgs =
> -    f:
> -    let
> -      fArgs = functionArgs f;
> -    in
> -    g: setFunctionArgs g fArgs;
> +  mirrorFunctionArgs = f: g: setFunctionArgs g (functionArgs f);

This `let` isn't unnecessary. It memoises the function args of `f` so that they don't need to be computed on every call to the mirrored function.
