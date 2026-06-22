From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Mon, 22 Jun 2026 18:54:40 +0000
Message-ID: <523484.rc3454731958@nixpkgs.nixlore.dev>
In-Reply-To: <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3454731958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -128,31 +121,42 @@ let
> [...]
> +      runHook preBuild
> +
> +      cache=$npmDeps
> +      if [ -n "''${makeCacheWritable-}" ]; then
> +        cp -r $npmDeps ./cache
> +        chmod -R u+w ./cache
> +        cache=./cache
> +      fi

I don't get what this is supposed to do. If you don't use the existing `makeCacheWritable` functionality there's no point in setting it.
