From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Mon, 04 May 2026 10:07:38 +0000
Message-ID: <502971.rc3180775783@nixpkgs.nixlore.dev>
In-Reply-To: <502971.patch.bc2562685c8d@nixpkgs.nixlore.dev>
References: <502971@nixpkgs.nixlore.dev> <502971.patch.bc2562685c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971#discussion_r3180775783
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -171,25 +186,34 @@ in
> [...]
> -
> -    systemd.globalEnvironment = lib.mkIf (config.i18n.supportedLocales != [ ]) {
> -      LOCALE_ARCHIVE = "${config.i18n.glibcLocales}/lib/locale/locale-archive";
> +    # When imperative, leave LANG/LC_* to pam_systemd so /etc/set-environment
> +    # does not override what localectl wrote to /etc/locale.conf.
> +    // lib.optionalAttrs (!cfg.imperativeLocale) (
> +      {
> +        LANG = cfg.defaultLocale;

I mean this LANG actually.
