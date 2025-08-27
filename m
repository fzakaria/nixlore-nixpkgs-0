From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Wed, 27 Aug 2025 00:18:10 +0000
Message-ID: <436651.rc2302461210@nixpkgs.nixlore.dev>
In-Reply-To: <436651.rc2299120039@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.rc2299120039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2302461210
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

Thanks for your input! I included your feedback concerning the systemd service. On the way I also realized it would actually be cleaner to just present the whole connection string as an option which made a number of things a little simpler.

I already had some code written that I had not yet pushed before your comments; instead of the specific structured options in `services.homebox.settings` I opted for top level options `services.homebox.{connectionString,prefixPath}`. Like this, I was also able to reflect the fact that `HBOX_STORAGE_PREFIX_PATH` is supposed to be able to be entirely absent. However, if you would like to see your approach instead, I can change it again. In any case, the end result should be mostly the same.

Also, do you agree that `services.homebox.environment` would be a better fit for the option name as opposed to `services.homebox.settings`, considering what we are actually doing with this option? I changed this as well now, but if you disagree I will revert that.
