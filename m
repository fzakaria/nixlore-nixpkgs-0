From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Thu, 29 Oct 2026 03:06:31 +0000
Message-ID: <570679.rc4408301434@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4408056822@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4408056822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4408301434
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -58,26 +58,38 @@ let
> [...]
> +              supp-group = if enableRedis then redisServer.group else null;
> +            }
> +          } -- ${lib.getExe cfg.package} "$@";;
> +        "${cfg.user}")
> +          exec ${lib.getExe cfg.package} "$@";;
> +        *)
> +          echo "Aborting, paperless-manage must be run as `root` or user `${cfg.user}`!" >&2
> +          echo "You may wish to rerun this with `sudo`" >&2

I do not think that means what you think it means. This is substituting `cfg.user` from the nix config, not running a bash shell to evaluate a command
