From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: verify that licenses aren't derivations
Date: Mon, 11 May 2026 04:48:29 +0000
Message-ID: <518906.rc3216412382@nixpkgs.nixlore.dev>
In-Reply-To: <518906.rc3216346657@nixpkgs.nixlore.dev>
References: <518906@nixpkgs.nixlore.dev> <518906.rc3216346657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518906#discussion_r3216412382
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
> @@ -141,6 +146,26 @@ lib.fix (self: {
> [...]
> +    in
> +    {
> +      name = "intersection<${concatStringsSep "," (map (t: t.name) types)}>";
> +      verify = v: all (func: func v) funcs;
> +    };
> +
> +  not =
> +    t:

In this case it's a logical inversion though. So a straight `inherit` won't work.
