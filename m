From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 16 Jul 2026 23:33:36 +0000
Message-ID: <490985.rc3599457310@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859125737@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859125737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3599457310
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,540 @@
> [...]
> +          Files in this directory matching the glob `_nixos-*` (reserved for Nix-managed dynamic configurations) will be deleted as part of
> +          `systemd-tmpfiles-resetup.service`, _**regardless of their origin.**_.
> +          :::
> +        '';
> +      };
> +      files = mkOption {
> +        type = attrsOf (submodule {
> +          options.settings = mkOption {

Closing, please rereview if you think this should still be implemented

Edit: Github can't mark this as resolved for some reason. Not sure why.
