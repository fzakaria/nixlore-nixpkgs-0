From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Wed, 04 Mar 2026 20:42:24 +0000
Message-ID: <490985.rc2885994727@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859103255@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859103255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2885994727
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -241,9 +240,11 @@ in
> [...]
> +          # need to do the symlinks here because of strict
> +          # systemd tmpfiles unsafe path transitions
>            preStart = ''
> -            mkdir -p ${cfg.dataDir}/config
> -            cp -f ${cfgFile} ${cfg.dataDir}/config/config.yml
> +            ln -sf  ${cfgFile} ${cfg.dataDir}/config/config.yml
> +            ln -sft ${cfg.dataDir}/config/ ${config.services.traefik.dataDir}
>            '';

sadly, no. I tried for a long time. Since traefik is owned by traefik, pangolin cannot link to it via tmpfiles... Group permissions also do nothing here.
