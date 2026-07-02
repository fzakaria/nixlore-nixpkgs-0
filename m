From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Thu, 02 Jul 2026 04:29:01 +0000
Message-ID: <537659.rc3510470952@nixpkgs.nixlore.dev>
In-Reply-To: <537659.patch.45ecf43c516f@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.patch.45ecf43c516f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3510470952
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta-types.nix b/lib/meta-types.nix
> @@ -157,7 +176,23 @@ lib.fix (self: {
>      in
>      {
>        name = "intersection<${concatStringsSep "," (map (t: t.name) types)}>";
> -      verify = v: all (func: func v) funcs;
> +      verify =
> +        # See the union verify comment above.
> +        if length funcs == 2 then

Same here. I doubt this is actually faster.
