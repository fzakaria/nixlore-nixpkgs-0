From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: re-introduce `nodejs.src`
Date: Wed, 25 Mar 2026 10:26:15 +0000
Message-ID: <501357.rc2987240162@nixpkgs.nixlore.dev>
In-Reply-To: <501357.rc2987140202@nixpkgs.nixlore.dev>
References: <501357@nixpkgs.nixlore.dev> <501357.rc2987140202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501357#discussion_r2987240162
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

> but I wonder if src deserves special treatment, there are many other attributes that one could want to access. wdyt of `slim = nodejs-slim;`.

The motivation for this PR is that there was always a `nodejs.src` (and that having a `nodejs.src` is a reasonable/convenient thing to want). The change in #481461 broke that. This PR provides a backwards-compatible way to restore that concept, which is convenient.

"Just" referring to `nodejs-slim.src` is not easy because you may have derivations that take 'nodejs' as a possibly-overridden parameter. Adding 'nodejs-slim' as a second parameter that would always have to be overridden in tandem with `nodejs` parameter would just be a mess.

The backwards-compatible change in this PR is especially convenient in cases where you'd like the same 'downstream' Nix code to evaluate successfully both against nixpkgs before #481461 and against nixpkgs after this fix - for example when using dream2nix but with a more recent nixpkgs.

About `inherit (nodejs-slim) src`: I agree this is in theory a 'neater' change, but unlike the `passthru` variant it means it's a mass rebuild.

I had _expected_ many more people being hit by `nodejs.src` disappearing, so I had expected a demand for a 'quick' solution (this PR) which then could later be cleaned up (moving to `inherit`, a PR going via `staging`). I'm surprised this hasn't been the case AFAICS.

I think I'll keep this PR open for now (as I still think this 'quick' solution may benefit many), but I'll also open a separate PR for the 'slightly neater solution that goes via staging': https://github.com/NixOS/nixpkgs/pull/503319.
