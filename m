From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Wed, 04 Mar 2026 20:39:46 +0000
Message-ID: <490985.rc2885982082@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859098447@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859098447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2885982082
X-GitHub-Login: jackrosenberg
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

This is used for the `acme.json`, so i don't think it can be removed.
