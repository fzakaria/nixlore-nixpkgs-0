From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: disable `allowAliases` in the pinned pkgs instance
Date: Thu, 21 Aug 2025 17:01:43 +0000
Message-ID: <435597.rc2291653433@nixpkgs.nixlore.dev>
In-Reply-To: <435597.patch.f646e56d7af1@nixpkgs.nixlore.dev>
References: <435597@nixpkgs.nixlore.dev> <435597.patch.f646e56d7af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435597#discussion_r2291653433
X-GitHub-Login: MattSturgeon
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

> I might say something like:
> 
> > Nixpkgs generally and CI specifically [do not use aliases](https://github.com/NixOS/nixpkgs/blob/ce9979ec1cdf56d0d5f159018c3f0cd829af684e/pkgs/top-level/release-outpaths.nix#L28), because we want to ensure that aliases do not become load-bearing parts of evaluation.
>
> -- @philiptaron https://github.com/NixOS/nixpkgs/pull/435597#issuecomment-3211409048

```suggestion
    # Nixpkgs generally and CI specifically do not use aliases,
    # because we want to ensure aliases do not become load-bearing:
    # https://github.com/NixOS/nixpkgs/blob/ce9979ec1c/pkgs/top-level/release-outpaths.nix#L28
```

?
