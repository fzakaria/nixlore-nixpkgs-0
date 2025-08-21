From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: disable `allowAliases` in the pinned pkgs instance
Date: Thu, 21 Aug 2025 17:09:01 +0000
Message-ID: <435597.rc2291672645@nixpkgs.nixlore.dev>
In-Reply-To: <435597.rc2291653433@nixpkgs.nixlore.dev>
References: <435597@nixpkgs.nixlore.dev> <435597.rc2291653433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435597#discussion_r2291672645
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -17,7 +17,13 @@ let
> [...]
>        nixpkgs;
>  
> -  pkgs = import nixpkgs' { inherit system; };
> +  pkgs = import nixpkgs' {
> +    inherit system;
> +    # We have a pinned nixpkgs revision, so we can safely disable aliases.
> +    # This ensures we don't inadvertently break the shell for anyone who
> +    # disables aliases globally.

The right place for all this documentation is, roughly speaking, everywhere -- in `release-outpaths.nix`, here, in `eval.yml`, and more. 

Or the proliferation of documentation sites is telling us that we should be passing through configuration options everywhere and should load it from one official site.
