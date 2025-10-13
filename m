From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: harden systemd service
Date: Mon, 13 Oct 2025 13:38:12 +0000
Message-ID: <438772.rc2426386681@nixpkgs.nixlore.dev>
In-Reply-To: <438772.patch.8f3726642f4e@nixpkgs.nixlore.dev>
References: <438772@nixpkgs.nixlore.dev> <438772.patch.8f3726642f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438772#discussion_r2426386681
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -42,6 +41,57 @@ in
> [...]
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +
> +        DeviceAllow = "";
> +        DevicePolicy = "closed";
> +        ReadWritePaths = [
> +          "/sys/class/hwmon"

I am not very familiar with this program, but should it have access to `/sys/bus/i2c/devices` (and possibly other paths) in case the drivers for the fan expose communication on other paths?

https://github.com/lm-sensors/lm-sensors/blob/42f240d2a457834bcbdf4dc8b57237f97b5f5854/prog/pwm/fancontrol#L342-L355
