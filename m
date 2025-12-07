From: "jbott" <jbott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: add plugin support
Date: Sun, 07 Dec 2025 22:43:08 +0000
Message-ID: <450849.rc2596665249@nixpkgs.nixlore.dev>
In-Reply-To: <450849.rc2460543363@nixpkgs.nixlore.dev>
References: <450849@nixpkgs.nixlore.dev> <450849.rc2460543363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450849#discussion_r2596665249
X-GitHub-Login: jbott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
> @@ -20,6 +27,11 @@ buildGoModule rec {
>      rm -rf pkg/e2e/
>    '';
>  
> +  preBuild = lib.optionalString (extraPlugins != [ ]) ''
> +    substituteInPlace vendor/github.com/docker/cli/cli-plugins/manager/manager_unix.go \
> +      --replace-fail /usr/libexec/docker/cli-plugins "${pluginsRef}/libexec/docker/cli-plugins"

I took a crack at doing it that way in this PR: https://github.com/NixOS/nixpkgs/pull/468812
