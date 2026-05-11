From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: verify that licenses aren't derivations
Date: Mon, 11 May 2026 04:25:49 +0000
Message-ID: <518906.rc3216346657@nixpkgs.nixlore.dev>
In-Reply-To: <518906.patch.ab2fe22124e9@nixpkgs.nixlore.dev>
References: <518906@nixpkgs.nixlore.dev> <518906.patch.ab2fe22124e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518906#discussion_r3216346657
X-GitHub-Login: llakala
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

Nitpick - we can do `inherit (t) verify;` here, to prevent the lookup on every call of the verify function. Doesn't really matter for our usage, but this is standard practice in korora (typing lib based on this file), so I'm trained to look out for it.
