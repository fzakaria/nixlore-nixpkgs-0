From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dhcpcd: 10.3.2 -> 10.5.2
Date: Sun, 22 Nov 2026 01:10:57 +0000
Message-ID: <591315.rc4655894689@nixpkgs.nixlore.dev>
In-Reply-To: <591315.rc4655500192@nixpkgs.nixlore.dev>
References: <591315@nixpkgs.nixlore.dev> <591315.rc4655500192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315#discussion_r4655894689
X-GitHub-Login: booxter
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

I think it's to mimic the order of choice already implemented for the command selector. Yes, it can probably be dropped since the existing `cfg.dhcp-dns == dhcpcdDnsCommand` should already avoid automatic group opt-in. But I'll leave it to the author if they want to respin.
