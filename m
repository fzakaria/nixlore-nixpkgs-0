From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Sat, 24 Oct 2026 19:07:35 +0000
Message-ID: <570679.rc4368176118@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4367831990@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4367831990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4368176118
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -53,26 +53,37 @@ let
> [...]
> +              group = cfg.group;
> +              supp-group = if enableRedis then redisServer.group else null;
> +            }
> +          } -- ${lib.getExe cfg.package} "$@";;
> +        "${cfg.user}")
> +          exec ${lib.getExe cfg.package} "$@";;
> +        *)
> +          echo "Aborting, paperless-manage must be run as `root` or user `${cfg.user}`!" >&2

Previously the script invoked `sudo` automatically, so now users need to `sudo paperless-manage` which is technically a breaking change as sandro pointed out. Would adding a hint to rerun as sudo be reasonable?
