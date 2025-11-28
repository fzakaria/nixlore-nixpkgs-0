From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: migrate to by-name
Date: Fri, 28 Nov 2025 16:32:12 +0000
Message-ID: <465982.rc2572115495@nixpkgs.nixlore.dev>
In-Reply-To: <465982.patch.dc29b7937a03@nixpkgs.nixlore.dev>
References: <465982@nixpkgs.nixlore.dev> <465982.patch.dc29b7937a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465982#discussion_r2572115495
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klipper-flash/simulator.cfg b/pkgs/by-name/kl/klipper-flash/simulator.cfg
> @@ -0,0 +1,43 @@
> [...]
> +CONFIG_WANT_SENSOR_ANGLE=y
> +CONFIG_NEED_SENSOR_BULK=y
> +CONFIG_CANBUS_FREQUENCY=1000000
> +CONFIG_INLINE_STEPPER_HACK=y
> +CONFIG_HAVE_GPIO=y
> +CONFIG_HAVE_GPIO_ADC=y
> +CONFIG_HAVE_GPIO_SPI=y
> +CONFIG_HAVE_GPIO_HARD_PWM=y

This `simulator.cfg` file is duplicated between `klipper-flash` and `klipper-firmware` packages. Both files contain identical configuration content. Consider using a single shared configuration file to avoid maintenance issues when updates are needed. One option is to have `klipper-flash` reference the config from `klipper-firmware`, or place the shared config in a common location.
```suggestion
# This file is intentionally left blank.
# The simulator.cfg configuration is shared with klipper-firmware.
# Please use pkgs/by-name/kl/klipper-firmware/simulator.cfg as the canonical source.
```
