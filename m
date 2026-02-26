From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 26 Feb 2026 13:40:11 +0000
Message-ID: <490985.rc2859103255@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.5aa43c8d38fd@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.5aa43c8d38fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2859103255
X-GitHub-Login: SigmaSquadron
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

With Traefik in its own directory, we can go back to feeding pangolin the config file via tmpfiles.
