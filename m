From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Wed, 24 Dec 2025 22:48:27 +0000
Message-ID: <473282.rc2646333511@nixpkgs.nixlore.dev>
In-Reply-To: <473282.patch.93cda47a1f20@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev> <473282.patch.93cda47a1f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#discussion_r2646333511
X-GitHub-Login: zowoq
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

Still need to change this to `sha256sum` and remove `--sha256`?
