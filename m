From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Mon, 09 Mar 2026 18:18:42 +0000
Message-ID: <494539.rc2907158450@nixpkgs.nixlore.dev>
In-Reply-To: <494539.rc2870323021@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev> <494539.rc2870323021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#discussion_r2907158450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
> @@ -35,6 +50,11 @@ buildGoModule (finalAttrs: {
>    doCheck = false;
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # make buildx available, it uses docker as a library
> +    # https://github.com/NixOS/nixpkgs/blob/43fc054052db6ca5df042dcbe823740aa6c9a7c2/pkgs/applications/virtualization/docker/default.nix#L339
> +    wrapProgram $out/bin/ddev \
> +      --prefix DOCKER_CLI_PLUGIN_DIRS : "${dockerCliPluginsDirs}"

And it also can be expanded with custom plugins without rebuilding if you know how.
