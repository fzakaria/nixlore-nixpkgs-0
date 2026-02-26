From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 26 Feb 2026 13:39:17 +0000
Message-ID: <490985.rc2859098447@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.5aa43c8d38fd@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.5aa43c8d38fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2859098447
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -217,21 +214,23 @@ in
> [...]
> +            mode = "0770";
> +          };
> +          "${cfg.dataDir}/config".d = {
> +            user = "pangolin";
> +            group = "fossorial";
> +            mode = "0770";
> +          };
> +          "${cfg.dataDir}/config/letsencrypt".d = {

Do we even need this? We used to have traefik running in a pangolin subdirectory because that's what upstream does, but since they do that because they're using docker and containers have no FHS, it feels pointless to do it here as well. We should be able to just leave traefik to the default `/var/lib/traefik` directory and it'll work, right?
