From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Wed, 29 Apr 2026 07:58:53 +0000
Message-ID: <502971.rc3159413749@nixpkgs.nixlore.dev>
In-Reply-To: <502971.rc3159387048@nixpkgs.nixlore.dev>
References: <502971@nixpkgs.nixlore.dev> <502971.rc3159387048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971#discussion_r3159413749
X-GitHub-Login: kajusnau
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

This is handled by the checks at lines 207 and 213.

The point is that a locale config should be available no matter if it's imperative or declarative.
In the case of imperative, an initial config is added, which can then be replaced by the user at runtime via any change to locale settings using `localectl`
