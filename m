From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sun, 17 May 2026 11:44:53 +0000
Message-ID: <521022.rc3254562977@nixpkgs.nixlore.dev>
In-Reply-To: <521022.patch.ab474d84bcc7@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev> <521022.patch.ab474d84bcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#discussion_r3254562977
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -57,92 +57,18 @@ in
> [...]
> -              type = lib.types.ints.between 0 4;
> -              description = ''
> -                Default log level from 0 to 4 (debug, info, important, warning,
> -                error).
> -              '';
> -            };
> -
> -            Firewall = lib.mkOption {

It probably also makes sense to keep the `services.opensnitch.settings.Firewall` option and default this to `nftables` if `config.networking.nftables.enable` is set and `iptables` otherwise. Previously this config option was *discoverable* and so it was obvious to explicitly set it as nftables, but if we abstract it away people have to *know* to set it to `nftables` which is less obvious without a dedicated option.

The missing default is of course not your fault, but causes more harm now that the explicit option is gone entirely.
