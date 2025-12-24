From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Wed, 24 Dec 2025 19:33:56 +0000
Message-ID: <473282.rc2646191408@nixpkgs.nixlore.dev>
In-Reply-To: <473282.rc2644455168@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev> <473282.rc2644455168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#discussion_r2646191408
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -16,38 +16,129 @@
> [...]
> +      build.inhibitSwitch = pkgs.writeTextFile {
> +        name = "switch-inhibitors";
> +        text = lib.concatMapStringsSep "\n" (drv: drv.outPath) config.system.switch.inhibitors;
> +      };
> +
> +      preSwitchChecks.switchInhibitors =
> +        let
> +          realpath = lib.getExe' pkgs.uutils-coreutils-noprefix "realpath";

Fixed.
