From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 03:52:49 +0000
Message-ID: <482512.rc2715203241@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715101799@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715101799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2715203241
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
>        example = {
> -        http.routers.router1 = {
> -          rule = "Host(`localhost`)";
> -          service = "service1";
> +        "dashboard".settings = {
> +          http.routers."api" = {
> +            service = "api@internal";
> +            rule = "Host(`192.168.122.217`)";

Changed to an example IP. (TEST-NET 2)
