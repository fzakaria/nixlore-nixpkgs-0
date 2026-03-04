From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Wed, 04 Mar 2026 23:19:26 +0000
Message-ID: <490985.rc2886643078@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859106063@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859106063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2886643078
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -429,20 +430,17 @@ in
> [...]
> +    # needed so that traefik can write to the acme.json
> +    systemd.services.traefik.serviceConfig.ReadWritePaths = [ "${cfg.dataDir}/config/letsencrypt/" ];
>      services.traefik = {
>        enable = true;
> -      group = "fossorial";
> -      dataDir = "${cfg.dataDir}/config/traefik";
> -      staticConfigOptions = {
> +      supplementaryGroups = [ "fossorial" ];

I understand, but I fail to see why acme.json needs to be in the pangolin config directory.
