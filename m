From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 31 May 2026 20:52:02 +0000
Message-ID: <490985.rc3330915735@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3330915735
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,551 @@
> [...]
> -        http.services.service1.loadBalancer.servers = [ { url = "http://localhost:8080"; } ];
> +          ::: {.note}
> +          Due to [a limitation in Traefik](https://github.com/traefik/traefik/issues/10890); any syntax error in a routing configuration will cause the _**entire file provider**_ to be ignored.
> +          This may cause interuption in service, which may include access to the Traefik dashboard, if [enabled and configured](https://doc.traefik.io/traefik/reference/install-configuration/api-dashboard/).
> +          :::
> +        '';
> +      };
> +      # TODO: Drop in 27.05.

This should not be dropped. See PR comments and comments below
