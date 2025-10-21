From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 10:25:54 +0000
Message-ID: <437073.rc2447624721@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2447624721
X-GitHub-Login: jackrosenberg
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

i've had some issues with systemd linking in the past, will this still work as expected if the user is not `traefik`?
