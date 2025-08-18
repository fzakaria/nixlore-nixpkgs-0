From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lact: allow configuring declaratively
Date: Mon, 18 Aug 2025 06:19:59 +0000
Message-ID: <427876.rc2281398465@nixpkgs.nixlore.dev>
In-Reply-To: <427876.rc2281370494@nixpkgs.nixlore.dev>
References: <427876@nixpkgs.nixlore.dev> <427876.rc2281370494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427876#discussion_r2281398465
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -4,9 +4,10 @@
>    pkgs,
>    ...
>  }:
> -
>  let
>    cfg = config.services.lact;
> +  configFormat = pkgs.formats.yaml { };
> +  configFile = configFormat.generate "lact-config.json" cfg.settings;

Oof I forgot to rename the generated file. I'll fix it.
