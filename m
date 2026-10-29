From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Thu, 29 Oct 2026 23:21:39 +0000
Message-ID: <570679.rc4418913465@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4408055482@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4408055482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4418913465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -58,26 +58,38 @@ let
> [...]
> +              user = cfg.user;
> +              group = cfg.group;
> +              supp-group = if enableRedis then redisServer.group else null;
> +            }
> +          } -- ${lib.getExe cfg.package} "$@";;
> +        "${cfg.user}")
> +          exec ${lib.getExe cfg.package} "$@";;
> +        *)

nice, that works
