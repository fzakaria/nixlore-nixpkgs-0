From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Thu, 25 Dec 2025 10:01:41 +0000
Message-ID: <473282.rc2646819029@nixpkgs.nixlore.dev>
In-Reply-To: <473282.rc2646333511@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev> <473282.rc2646333511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#discussion_r2646819029
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -16,38 +16,129 @@
> [...]
> +        name = "switch-inhibitors";
> +        text = lib.concatMapStringsSep "\n" (drv: drv.outPath) config.system.switch.inhibitors;
> +      };
> +
> +      preSwitchChecks.switchInhibitors =
> +        let
> +          realpath = lib.getExe' pkgs.coreutils "realpath";
> +          hashsum = lib.getExe' pkgs.coreutils "hashsum";

Ugh, sorry, I was already half asleep it seems. Fixed this now.
