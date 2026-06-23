From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 23 Jun 2026 19:46:37 +0000
Message-ID: <533376.rc3462502608@nixpkgs.nixlore.dev>
In-Reply-To: <533376.patch.a90d993610ce@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.patch.a90d993610ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3462502608
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -214,7 +214,27 @@ let
> [...]
>    };
>  
> -  pkgs = boot stages;
> +  fixedPoint = boot stages;
> +
> +  pkgs =
> +    if config.attrPathsDisallowedForInternalUse == [ ] then
> +      fixedPoint

Is it worth noting here (and/or in stage.nix) that `config.attrPathsDisallowedForInternalUse` should only be non-empty in CI,[^1] so this happy path avoids a performance hit for end-users?

[^1]: or phrased differently, should always be empty outside of CI.
