From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: disable `allowAliases` in the pinned pkgs instance
Date: Thu, 21 Aug 2025 15:57:28 +0000
Message-ID: <435597.rc2291496610@nixpkgs.nixlore.dev>
In-Reply-To: <435597.patch.f646e56d7af1@nixpkgs.nixlore.dev>
References: <435597@nixpkgs.nixlore.dev> <435597.patch.f646e56d7af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435597#discussion_r2291496610
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -17,7 +17,13 @@ let
> [...]
>  
> -  pkgs = import nixpkgs' { inherit system; };
> +  pkgs = import nixpkgs' {
> +    inherit system;
> +    # Although it's not recommended, some contributors choose to disable aliases globally.
> +    # Since we have a pinned nixpkgs revision, we can safely disable aliases here.
> +    # Doing so ensures we don't accidentally break the shell for such contributors.
> +    allowAliases = false;

I'm not sure whether I agree on the "not recommended" part. I think it's totally fine to do that, especially the way we use it.
