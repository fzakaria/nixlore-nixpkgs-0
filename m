From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thermald: follow upstream as much as possible
Date: Mon, 23 Nov 2026 12:36:32 +0000
Message-ID: <587565.rc4665898912@nixpkgs.nixlore.dev>
In-Reply-To: <587565.rc4659683335@nixpkgs.nixlore.dev>
References: <587565@nixpkgs.nixlore.dev> <587565.rc4659683335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587565#discussion_r4665898912
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -46,21 +46,30 @@ in
> [...]
> -            ${lib.optionalString cfg.debug "--loglevel=debug"} \
> -            ${lib.optionalString cfg.ignoreCpuidCheck "--ignore-cpuid-check"} \
> -            ${if cfg.configFile != null then "--config-file ${cfg.configFile}" else "--adaptive"} \
> -            --dbus-enable
> -        '';
> +        RestartSec = "5s";
> +        ExecStart = [
> +          ""

This was so helpful thank you so much. Really great learning opportunity for me!
