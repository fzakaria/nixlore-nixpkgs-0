From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dhcpcd: 10.3.2 -> 10.5.2
Date: Sat, 21 Nov 2026 23:18:03 +0000
Message-ID: <591315.rc4655500192@nixpkgs.nixlore.dev>
In-Reply-To: <591315.patch.ad2d527dd58f@nixpkgs.nixlore.dev>
References: <591315@nixpkgs.nixlore.dev> <591315.patch.ad2d527dd58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315#discussion_r4655500192
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
> @@ -65,6 +66,13 @@ let
>      ''}
>      exec ${cfg.package}/bin/captive-browser
>    '';
> +
> +  iface =
> +    prefixes: optionalString cfg.bindInterface (escapeShellArgs (prefixes ++ [ cfg.interface ]));
> +
> +  useDhcpcd = !config.networking.networkmanager.enable && config.networking.dhcpcd.enable;

Not sure I understand why we aso check for !networkmanager here.
