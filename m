From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Wed, 04 Mar 2026 10:38:30 +0000
Message-ID: <490985.rc2883051741@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859060886@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859060886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2883051741
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/traefik.nix b/nixos/tests/traefik.nix
> @@ -53,21 +56,16 @@
> [...]
> +          static.settings = {
>              global = {
>                checkNewVersion = false;
>                sendAnonymousUsage = false;
>              };
>  
> -            entryPoints.web.address = ":\${HTTP_PORT}";
> +            entryPoints.web.address = ":\80";

Please also add to the release notes that envSubst is no longer used in this module, as it is a breaking change.
