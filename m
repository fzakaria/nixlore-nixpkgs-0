From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 31 Jan 2026 15:15:06 +0000
Message-ID: <483360.rc2749668322@nixpkgs.nixlore.dev>
In-Reply-To: <483360.rc2747244519@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.rc2747244519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2749668322
X-GitHub-Login: Gliczy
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

Sorry, I should I been clearer, the service will fail if no scheduler is configured. And, if the service fails, we cannot use `scxctl` to start/switch a scheduler, so I think we should set a default scheduler.

I'm not sure which one would be a good fit for the default, perhaps `scx_flash` or `scx_lavd`, `services.scx.scheduler` set `scx_rustland` by default, so we could also pick that one for consistency?
