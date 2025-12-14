From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: deprecate legacy runtime directory
Date: Sun, 14 Dec 2025 22:55:52 +0000
Message-ID: <457055.rc2617571208@nixpkgs.nixlore.dev>
In-Reply-To: <457055.patch.d3e080f5ac42@nixpkgs.nixlore.dev>
References: <457055@nixpkgs.nixlore.dev> <457055.patch.d3e080f5ac42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457055#discussion_r2617571208
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -204,22 +192,26 @@ let
> [...]
>            Defaults to Unix domain sockets. To use TCP sockets, set this to a TCP address and `BIND_NETWORK` to `"tcp"`.
>          '';
>          example = ":8080";
>          type = types.str;
>        };
>        METRICS_BIND = lib.mkOption {
> -        default = "/run/anubis/${instanceName name}-metrics.sock";
> +        default = "${runtimeDirectoryPrefix name}anubis-metrics.sock";

Same here, the `anubis-` prefix in `anubis-metrics.sock` seems more than a bit redundant.
