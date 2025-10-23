From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 05:27:56 +0000
Message-ID: <454551.rc2453958401@nixpkgs.nixlore.dev>
In-Reply-To: <454551.patch.207f23bf08f0@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.patch.207f23bf08f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2453958401
X-GitHub-Login: h7x4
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

This should probably add `iio-sensor-proxy.service` to `requires` and `after` as well.
