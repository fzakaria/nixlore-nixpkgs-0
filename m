From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: add plugin support
Date: Fri, 24 Oct 2025 13:42:30 +0000
Message-ID: <450849.rc2460543363@nixpkgs.nixlore.dev>
In-Reply-To: <450849.patch.625ceffaa516@nixpkgs.nixlore.dev>
References: <450849@nixpkgs.nixlore.dev> <450849.patch.625ceffaa516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450849#discussion_r2460543363
X-GitHub-Login: SuperSandro2000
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

Can we patch the code instead to fully rely on PATH or another env? Or do we maybe have such an env already in the code?
