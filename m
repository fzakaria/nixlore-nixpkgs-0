From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Fri, 02 Jan 2026 18:35:23 +0000
Message-ID: <473282.rc2658216342@nixpkgs.nixlore.dev>
In-Reply-To: <473282.rc2658089305@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev> <473282.rc2658089305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#discussion_r2658216342
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -197,133 +218,205 @@ in
> [...]
> -          "--refresh"
> -          "--flake ${cfg.flake}"
> +  config = lib.mkMerge [
> +
> +    {
> +      system = {
> +        autoUpgrade.rebootTriggers = [
> +          config.system.build.initialRamdisk

Yeah, this is blocking eval of the whole jobset on Hydra (and thus blocking the `nixos-unstable` channel).
