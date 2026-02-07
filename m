From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/captive-browser: remove the udhcpc setcap wrapper fallback
Date: Sat, 07 Feb 2026 16:08:01 +0000
Message-ID: <487775.rc2777725897@nixpkgs.nixlore.dev>
In-Reply-To: <487775.patch.eb65b00f1e01@nixpkgs.nixlore.dev>
References: <487775@nixpkgs.nixlore.dev> <487775.patch.eb65b00f1e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487775#discussion_r2777725897
X-GitHub-Login: SuperSandro2000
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

This is wrong. The module system should never use throw as that halts the entire evaluation. Instead assertions must always be used.
