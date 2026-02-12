From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xpadneo: add module parameter configuration options
Date: Thu, 12 Feb 2026 02:04:03 +0000
Message-ID: <489253.rc2796412936@nixpkgs.nixlore.dev>
In-Reply-To: <489253.patch.fc1740caaf13@nixpkgs.nixlore.dev>
References: <489253@nixpkgs.nixlore.dev> <489253.patch.fc1740caaf13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489253#discussion_r2796412936
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/xpadneo.nix b/nixos/modules/hardware/xpadneo.nix
> @@ -1,17 +1,126 @@
> [...]
> +      '';
> +    };
>    };
> 
>    config = lib.mkIf cfg.enable {
> +    hardware.xpadneo.settings =
> +      lib.optionalAttrs (cfg.rumbleAttenuation.overall != 0 || cfg.rumbleAttenuation.triggers != null) {
> +        rumble_attenuation = lib.mkDefault "${toString cfg.rumbleAttenuation.overall}${

With `lib.mkDefault`, `hardware.xpadneo.settings.rumble_attenuation` will always implicitly override `hardware.xpadneo.rumbleAttenuation` if both are specified in your NixOS config.

I think it would be preferable to remove the `lib.mkDefault` here (and also for quirks), so an error will be thrown if they conflict.

To avoid two separate ways to configure the same option altogether, another possible approach would be to use [freeform modules](https://nixos.org/manual/nixos/stable/#sec-settings-attrs-options) + the [apply](https://github.com/NixOS/nixpkgs/blob/0a1cb2642010199821ce4be68b9c51f98466d8a4/lib/options.nix#L109-L110) parameter passed to `mkOption` to convert attrs to a string.

Though I'll leave whichever approach you prefer up to you.
