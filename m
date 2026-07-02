From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Thu, 02 Jul 2026 04:28:47 +0000
Message-ID: <537659.rc3510470311@nixpkgs.nixlore.dev>
In-Reply-To: <537659.patch.45ecf43c516f@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.patch.45ecf43c516f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3510470311
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta-types.nix b/lib/meta-types.nix
> @@ -145,7 +147,24 @@ lib.fix (self: {
>      in
>      {
>        name = "union<${concatStringsSep "," (map (t: t.name) types)}>";
> -      verify = v: any (func: func v) funcs;
> +      verify =
> +        # Unions are almost always small; unrolling them saves a closure
> +        # allocation and an `any` primop call per verification.
> +        if length funcs == 2 then

Is this actually faster or just an assumption? I suspect that the `let`'s and `if` statements actually eat up any gains.
The code also reads much worse now.
