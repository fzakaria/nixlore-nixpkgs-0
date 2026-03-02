From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Mon, 02 Mar 2026 11:37:44 +0000
Message-ID: <494539.rc2871954762@nixpkgs.nixlore.dev>
In-Reply-To: <494539.rc2863316226@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev> <494539.rc2863316226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#discussion_r2871954762
X-GitHub-Login: MarcelCoding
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

Depending on how users override the docker plugins nix is not relay able to determinate the plugins. Using the environment variable seems like a nice middle way. 

Regarding docker compose: it did not seem like an issue that it was not added to the plugin list. So I would not add it until it should be an issue.
