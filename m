From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Mon, 25 Aug 2025 20:55:52 +0000
Message-ID: <436651.rc2299120039@nixpkgs.nixlore.dev>
In-Reply-To: <436651.patch.91352f2f836d@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.patch.91352f2f836d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2299120039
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

I think this connection string can also contain option with a `?` so then this replace will fail. It might be a better idea to have a `services.homebox.dataFolder` option and we generate the connection string in the module. and if people need something more specific they can set the `dataFolder` to `null` and set `HBOX_STORAGE_CONN_STRING` themselves?
