From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 31 May 2026 20:41:31 +0000
Message-ID: <490985.rc3330901187@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3330901187
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,551 @@
> [...]
> +    splitStringBy
> +    ;
> +
>    cfg = config.services.traefik;
> +  opt = options.services.traefik;
>  
> -  format = pkgs.formats.toml { };
> +  # check if the option has been changed

Rather than using a bunch of `mkIf` statements, options should be set with defaults instead. for example, add an option `install.settings.providers.directory` with the default value of `routing.dir`
