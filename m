From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: re-introduce `nodejs.src`
Date: Wed, 25 Mar 2026 10:53:43 +0000
Message-ID: <501357.rc2987382353@nixpkgs.nixlore.dev>
In-Reply-To: <501357.rc2987140202@nixpkgs.nixlore.dev>
References: <501357@nixpkgs.nixlore.dev> <501357.rc2987140202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501357#discussion_r2987382353
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
> @@ -5,7 +5,10 @@
>  }:
>  symlinkJoin {
>    pname = "nodejs";
> -  inherit (nodejs-slim) version passthru meta;
> +  inherit (nodejs-slim) version meta;
> +  passthru = nodejs-slim.passthru // {
> +    src = nodejs-slim.src;

> "Just" referring to `nodejs-slim.src` is not easy because you may have derivations that take 'nodejs' as a possibly-overridden parameter.

That's exactly what I had in mind for my second suggestion: anyway, I've opened https://github.com/NixOS/nixpkgs/pull/503326 that implements that suggestion

> About `inherit (nodejs-slim) src`: I agree this is in theory a 'neater' change, but unlike the `passthru` variant it means it's a mass rebuild.

I think you misreading my suggestion, I was not suggesting you moved it out of the passthru.
