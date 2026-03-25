From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: re-introduce `nodejs.src`
Date: Wed, 25 Mar 2026 11:00:24 +0000
Message-ID: <501357.rc2987420445@nixpkgs.nixlore.dev>
In-Reply-To: <501357.rc2987140202@nixpkgs.nixlore.dev>
References: <501357@nixpkgs.nixlore.dev> <501357.rc2987140202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501357#discussion_r2987420445
X-GitHub-Login: raboof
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

> > About `inherit (nodejs-slim) src`: I agree this is in theory a 'neater' change, but unlike the `passthru` variant it means it's a mass rebuild.
> 
> I think you misreading my suggestion, I was not suggesting you moved it out of the passthru.

Ah you're right I misread. I can update the PR.
