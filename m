From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: disable `allowAliases` in the pinned pkgs instance
Date: Thu, 21 Aug 2025 15:57:08 +0000
Message-ID: <435597.rc2291495763@nixpkgs.nixlore.dev>
In-Reply-To: <435597.patch.f646e56d7af1@nixpkgs.nixlore.dev>
References: <435597@nixpkgs.nixlore.dev> <435597.patch.f646e56d7af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435597#discussion_r2291495763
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

Maybe it's unnecessary to comment on whether or not it is recommended here?

```suggestion
    # Some contributors choose to disable aliases globally.
```
