From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Fri, 29 Aug 2025 09:20:32 +0000
Message-ID: <436651.rc2309652549@nixpkgs.nixlore.dev>
In-Reply-To: <436651.rc2299120039@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.rc2299120039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2309652549
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -80,56 +96,74 @@ in
> [...]
> -          "AF_INET"
> -          "AF_INET6"
> -          "AF_NETLINK"
> +    systemd =
> +      let
> +        workDir =
> +          if (lib.strings.hasPrefix "file://" cfg.settings.HBOX_STORAGE_CONN_STRING) then
> +            lib.strings.replaceStrings [ "file://" ] [ "" ] cfg.settings.HBOX_STORAGE_CONN_STRING

I think naming the freeform option `settings` is the preferred nixos as per https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md which I would say applies to this as well? At least that's why I always default to using settings as the key.
