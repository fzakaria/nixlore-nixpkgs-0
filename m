From: "rfay" <rfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Mon, 02 Mar 2026 21:12:49 +0000
Message-ID: <494539.rc2874689665@nixpkgs.nixlore.dev>
In-Reply-To: <494539.rc2870323021@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev> <494539.rc2870323021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#discussion_r2874689665
X-GitHub-Login: rfay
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

Well, I guess it's good that the same hack would be applied to DDEV as to th Docker CLI.  Since that isn't an env var that shows up in any Docker docs, it got my warning senses up. Seems like a very poor strategy for NixOS to use.
