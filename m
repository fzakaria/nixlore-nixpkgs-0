From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thermald: follow upstream as much as possible
Date: Mon, 23 Nov 2026 02:07:20 +0000
Message-ID: <587565.rc4661183683@nixpkgs.nixlore.dev>
In-Reply-To: <587565.rc4659683335@nixpkgs.nixlore.dev>
References: <587565@nixpkgs.nixlore.dev> <587565.rc4659683335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587565#discussion_r4661183683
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

This does not help me understand. `ExecStart` [documentation](https://freedesktop.org/software/systemd/man/latest/systemd.service.html#ExecStart=) specifies that unless the type is `oneshot` only one command may be specified. You have changed the original definition of `ExecStart` from a multiline string to a list of multiline strings.
Further your first item is an empty string, the second is a function that generates a string.

I do not understand why the `ExecStart=` isn't as follows:
```nix
          ExecStart = lib.concatStringsSep " " (
            [
              "${cfg.package}/sbin/thermald"
              "--systemd"
              "--dbus-enable"
              (if cfg.configFile != null then "--config-file ${cfg.configFile}" else "--adaptive")
            ]
            ++ lib.optional cfg.debug "--loglevel=debug"
            ++ lib.optional cfg.ignoreCpuidCheck "--ignore-cpuid-check"
          ));
```

Could you help me understand so I can learn what you mean?
