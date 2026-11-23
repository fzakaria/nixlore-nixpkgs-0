From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thermald: follow upstream as much as possible
Date: Mon, 23 Nov 2026 04:23:47 +0000
Message-ID: <587565.rc4661811880@nixpkgs.nixlore.dev>
In-Reply-To: <587565.rc4659683335@nixpkgs.nixlore.dev>
References: <587565@nixpkgs.nixlore.dev> <587565.rc4659683335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587565#discussion_r4661811880
X-GitHub-Login: savyajha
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

Since the module now has `systemd.packages = [ cfg.package ]`, the upstream `thermald.service` is installed as-is, and that unit already sets `ExecStart=`. When a unit comes from a package, NixOS doesn't generate a whole new unit from `systemd.services.thermald`; it writes the module's settings as a drop-in (`thermald.service.d/overrides.conf`) on top of upstream's.

In a drop-in, `ExecStart=` adds to the existing value instead of replacing it. With your version the service would end up with two `ExecStart=` lines (upstream's and ours), and since this isn't `Type=oneshot`, systemd refuses to start it.

Assigning an empty value clears the list, which is documented under `ExecStart=` in `systemd.service(5)`, and `systemd.unit(5)` uses the same pattern in its drop-in example. The list makes NixOS write:

```ini
ExecStart=
ExecStart=/nix/store/…/thermald --systemd --dbus-enable …
```

The first line clears upstream's command and the second sets ours, so there's still only one command in the end. You can check with `systemctl cat thermald` on a machine running this: it shows upstream's unit followed by overrides.conf.
