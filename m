From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Mon, 25 Aug 2025 22:05:11 +0000
Message-ID: <436651.rc2299242267@nixpkgs.nixlore.dev>
In-Reply-To: <436651.rc2299120039@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.rc2299120039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2299242267
X-GitHub-Login: Swarsel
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

Good point, and I like that idea. Am I understanding you right that by `services.homebox.dataFolder`, you mean only the root path as set in `..._CONN_STRING`, and not the previous equivalent of `HBOX_STORAGE_DATA`, which would have been `${..._CONN_STRING}/${..._PREFIX_PATH}`? 

If yes, a user would set `services.homebox.dataFolder = /var/lib/homebox` (we should maybe then call the option `dataDir` to make it consistent with other modules), and they would still set the prefix using `settings.HBOX_STORAGE_PREFIX_PATH`. That way should be easy to implement. Maybe we should then also introduce an option for the prefix to make this more clear?
