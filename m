From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Wed, 29 Apr 2026 07:54:07 +0000
Message-ID: <502971.rc3159387048@nixpkgs.nixlore.dev>
In-Reply-To: <502971.patch.bc2562685c8d@nixpkgs.nixlore.dev>
References: <502971@nixpkgs.nixlore.dev> <502971.patch.bc2562685c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971#discussion_r3159387048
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

I don't think this should be set in case there is imperative configuration, right?
