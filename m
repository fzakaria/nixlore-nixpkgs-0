From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Wed, 11 Mar 2026 10:03:09 +0000
Message-ID: <490985.rc2917250538@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859117641@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859117641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2917250538
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,540 @@
> [...]
> +          ::: {.note}
> +          You cannot use this option alongside the declarative configuration options.
> +          :::
> +        '';
> +      };
> +      dir = mkOption {
> +        default = if cfg.dynamic.file == opt.dynamic.file.default then "/var/lib/traefik/dynamic" else null;
> +        defaultText = literalExpression "if cfg.dynamic.file == opt.dynamic.file.default then '/var/lib/traefik/dynamic' else null";

By that do you mean we already have assertions or will add them, or?
