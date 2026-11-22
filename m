From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dhcpcd: 10.3.2 -> 10.5.2
Date: Sun, 22 Nov 2026 11:50:29 +0000
Message-ID: <591315.rc4657969566@nixpkgs.nixlore.dev>
In-Reply-To: <591315.rc4655500192@nixpkgs.nixlore.dev>
References: <591315@nixpkgs.nixlore.dev> <591315.rc4655500192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315#discussion_r4657969566
X-GitHub-Login: ostermayer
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

@Ma27 I added it to mirror the order used by the `dhcp-dns` default. With @booxter's comparison against `dhcpcdDnsCommand`, it's redundant for the default case. I'd leave it as-is for this PR so the approved head stays unchanged, but I'm happy to drop it if you'd prefer.
