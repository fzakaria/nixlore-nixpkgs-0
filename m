From: "rfay" <rfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Mon, 02 Mar 2026 03:14:07 +0000
Message-ID: <494539.rc2870315829@nixpkgs.nixlore.dev>
In-Reply-To: <494539.rc2863316226@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev> <494539.rc2863316226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#discussion_r2870315829
X-GitHub-Login: rfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
> @@ -2,24 +2,39 @@
> [...]
> +  makeBinaryWrapper,
>    versionCheckHook,
>    writableTmpDirAsHomeHook,
>  }:
>  
> +let
> +  dockerCliPlugins = [
> +    docker-buildx

`docker-compose` can be used as a binary directly, so DDEV uses it directly and keeps its own private version of docker-compose in (global-ddev-dir)/bin/docker-compose. But suddenly a couple of versions of `docker-compose` ago, they started requiring a newer version of the buildx plugin. That's why we were caught by surprise on buildx (and may yet figure out how to provide a private one).  So far we're not caught by any other plugins in DDEV and may be able to get the buildx one solved as a private binary before long.
