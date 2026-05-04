From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Mon, 04 May 2026 10:07:18 +0000
Message-ID: <502971.rc3180774397@nixpkgs.nixlore.dev>
In-Reply-To: <502971.rc3159387048@nixpkgs.nixlore.dev>
References: <502971@nixpkgs.nixlore.dev> <502971.rc3159387048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971#discussion_r3180774397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -5,24 +5,29 @@
>    ...
>  }:
>  let
> +  cfg = config.i18n;
> +  localeConf = pkgs.writeText "locale.conf" ''
> +    LANG=${cfg.defaultLocale}

I think I was pointing to the wrong LANG here.
