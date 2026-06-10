From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Wed, 10 Jun 2026 19:56:37 +0000
Message-ID: <517881.rc3391135599@nixpkgs.nixlore.dev>
In-Reply-To: <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3391135599
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1383,13 +1383,16 @@ let
> [...]
> -      concatMap pushDownProperties cfg.contents
> -    else if cfg._type or "" == "if" then
> -      map (mapAttrsIfAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
> -    else if cfg._type or "" == "override" then
> -      map (mapAttrsIfAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
> -    # FIXME: handle mkOrder?
> +    if cfg ? _type then
> +      if cfg._type == "if" then

I'm not entirely sure here if properties processing order would change any semantics @roberth?
