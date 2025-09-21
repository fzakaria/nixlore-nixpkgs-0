From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: 1.31.0 -> 1.31.3, nixos/bcachefs: Use out-of-tree module.
Date: Sun, 21 Sep 2025 17:42:53 +0000
Message-ID: <444428.rc2366323111@nixpkgs.nixlore.dev>
In-Reply-To: <444428.rc2366223443@nixpkgs.nixlore.dev>
References: <444428@nixpkgs.nixlore.dev> <444428.rc2366223443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444428#discussion_r2366323111
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -235,6 +235,10 @@ in
>          system.fsPackages = [ cfg.package ];
>          services.udev.packages = [ cfg.package ];
>  
> +        boot.extraModulePackages = lib.optionals (!config.boot.kernelPackages.bcachefs.meta.broken) [

Hm, `meta.broken` is how our ZFS kernel package indicates its kernel compatibility. Though we don't try to read that value to determine whether to include it, given that it's the only option for ZFS anyway... Still, I think that a package which is marked broken is cleaner than the attr mysteriously not existing; I think the latter would be much more confusing to encounter if you didn't know why the external module didn't support your kernel.
