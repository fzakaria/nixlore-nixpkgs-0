From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 22:20:43 +0000
Message-ID: <437073.rc2449856569@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2447624721@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2447624721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2449856569
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,165 +4,493 @@
> [...]
> +            mode = "0700";
> +          };
> +          "${cfg.dynamic.dir}/_nixos-*".r = { };
> +        }
> +        // (mapAttrs' (
> +          name: value:
> +          nameValuePair "${cfg.dynamic.dir}/_nixos-${name}.yml" {
> +            "L+" = {

Good point, I don't know when exactly linking happens off the top of my head. I could do the testing but I won't have time for quite a while.
