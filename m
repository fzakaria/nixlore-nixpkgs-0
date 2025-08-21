From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: disable `allowAliases` in the pinned pkgs instance
Date: Thu, 21 Aug 2025 16:02:25 +0000
Message-ID: <435597.rc2291509010@nixpkgs.nixlore.dev>
In-Reply-To: <435597.rc2291495763@nixpkgs.nixlore.dev>
References: <435597@nixpkgs.nixlore.dev> <435597.rc2291495763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435597#discussion_r2291509010
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -17,7 +17,13 @@ let
>      else
>        nixpkgs;
>  
> -  pkgs = import nixpkgs' { inherit system; };
> +  pkgs = import nixpkgs' {
> +    inherit system;
> +    # Although it's not recommended, some contributors choose to disable aliases globally.

> I'm not sure whether I agree on the "not recommended" part. I think it's totally fine to do that, especially the way we use it.

I was intending to say that disabling it globally isn't recommended, not to say that disabling it on specific instances with known/pinned sources.

My justification is that disabling aliases globally is bound to cause issues when getting different and/or arbitrary revisions of nixpkgs. Or when using other people's configurations, flakes, etc.

But I agree. This comment isn't the place to say this, and it could easily be confused for saying what we're doing here isn't recommended.
