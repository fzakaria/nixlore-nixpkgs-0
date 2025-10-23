From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 06:31:59 +0000
Message-ID: <454551.rc2454060661@nixpkgs.nixlore.dev>
In-Reply-To: <454551.rc2453958401@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.rc2453958401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2454060661
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iio-niri.nix b/nixos/modules/programs/iio-niri.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    hardware.sensor.iio.enable = true;
> +
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.user.services.iio-niri = {

Unfortunately `iio-sensor-proxy.service` is not a user service and so systemd is unable to find it for the `requires` and `after` in the unit file. I don't think I can use a system unit in a user service right?
