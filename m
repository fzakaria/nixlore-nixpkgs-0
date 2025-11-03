From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/ddccontrol: enable hardware.i2c and mention its group
Date: Mon, 03 Nov 2025 08:03:48 +0000
Message-ID: <457031.rc2485607946@nixpkgs.nixlore.dev>
In-Reply-To: <457031.rc2479892055@nixpkgs.nixlore.dev>
References: <457031@nixpkgs.nixlore.dev> <457031.rc2479892055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457031#discussion_r2485607946
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/ddccontrol.nix b/nixos/modules/services/hardware/ddccontrol.nix
> @@ -10,31 +10,47 @@ let
> [...]
> +        ddccontrol for controlling displays.
> +
> +        This [enables `hardware.i2c`](#opt-hardware.i2c.enable), so note to add
> +        yourself to [`hardware.i2c.group`](#opt-hardware.i2c.group).
> +      '';
> +      package = lib.mkPackageOption pkgs "package with which to control brightness" {
> +        default = [ "ddccontrol" ];
> +        example = [ "ddcui" ];

Thanks @aanderse for showing you interest! You are correct that `ddcui` and many other ddc options don't include systemd or dbus services. However, I was mainly thinking of the fact this package is added to `environment.systemPackages`.

I performed a slightly more thorough review of the available software that handles monitors' settings with ddc, and found out that `ddcutil` & `ddcui` are capable of changing monitors' settings without requiring any systemd or dbus services, but they do require I2C and `ddcci_backlight` kernel module. Also, the following GNOME extensions work with simply `ddcutil` available in `$PATH`:

- https://gitlab.gnome.org/Nei/gnome-shell-extension-monitor-brightness-volume
- https://extensions.gnome.org/extension/8316/monitor-ddc-brightnesscontrast/ works but requires [this trivial classic Nix patch](https://github.com/leoleguizamon97/gnome-ddc-brightness-contrast/pull/1)

Hence for the above too, adding `ddcutil` only for `environment.systemPackages` is sufficient, and it causes no harm that the NixOS module adds `ddcutil` also to `{dbus,systemd}.packages`.

I also found out [The GNOME extension display-adjustment](https://gitlab.com/w8jcik/display-adjustment) which works if `dbus.packages` includes a new package named [ddcutil-service](https://github.com/digitaltrails/ddcutil-service). Hence, for a user to use this package adding the package to `dbus.package` via the module is very helpful IMO.

Therefor I changed the description and changed the example of the `package` option to `ddcutil-service` - just for users of `display-adjustment` GNOME extension, and [`vdu_controls`](https://github.com/digitaltrails/vdu_controls). For users of the other extensions they can use the service to install `ddcutil`, or use `null` if they wish to do it by themselves. What do you think?
