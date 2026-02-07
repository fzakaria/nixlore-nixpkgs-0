From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/captive-browser: remove the udhcpc setcap wrapper fallback
Date: Sat, 07 Feb 2026 17:34:26 +0000
Message-ID: <487775.rc2777830365@nixpkgs.nixlore.dev>
In-Reply-To: <487775.rc2777725897@nixpkgs.nixlore.dev>
References: <487775@nixpkgs.nixlore.dev> <487775.rc2777725897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487775#discussion_r2777830365
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
> @@ -142,20 +142,9 @@ in
> [...]
>            "${cfg.package}/bin/systemd-networkd-dns ${iface [ ]}"
>          else
> -          "${config.security.wrapperDir}/udhcpc --quit --now -f ${iface [ "-i" ]} -O dns --script ${pkgs.writeShellScript "udhcp-script" ''
> -            if [ "$1" = bound ]; then
> -              echo "$dns"
> -            fi
> -          ''}"
> +          throw "programs.captive-browser.dhcp-dns must be set"

My goal was to make this equivalent to "no default value". Is there a way to do that? Or do I need to wrap the entire thing in an:

```
mkIf (config.networking.networkmanager.enable || config.networking.dhcpcd.enable || config.networking.useNetworkd)
```

But even if I do that, I need to provide _some_ value in the else case.
