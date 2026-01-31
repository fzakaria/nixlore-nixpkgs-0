From: "name-tar-xz" <name-tar-xz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 31 Jan 2026 19:32:38 +0000
Message-ID: <483360.rc2749908096@nixpkgs.nixlore.dev>
In-Reply-To: <483360.rc2747244519@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.rc2747244519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2749908096
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +        ::: {.note}
> +        Overriding this does not change the default scheduler; you should set `services.scx-loader.config.default_scheduler` for it.
> +        :::
> +      '';
> +    };
> +
> +    config = lib.mkOption {

I checked locally and the service only fails on an empty config not on no config, which is handled by the `mkIf`

The upstream [default](https://github.com/sched-ext/scx-loader/pull/22) is [`scx_cosmos`](https://github.com/sched-ext/scx-loader/blob/main/configs/scx_loader.toml#L2)
This is also true for [scx without loader](https://github.com/sched-ext/scx/pull/2855)
