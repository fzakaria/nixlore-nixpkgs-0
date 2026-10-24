From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Sat, 24 Oct 2026 18:53:34 +0000
Message-ID: <570679.rc4368134246@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4367831990@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4367831990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4368134246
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

`runuser` supports supplementary groups; sudo does not.
@mweinelt Can you weigh in on this? You said on matrix that there should be no hard dependency on sudo (in your opinion) and pointed me towards the netbox script this is based on.
