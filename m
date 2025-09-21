From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: 1.31.0 -> 1.31.3, nixos/bcachefs: Use out-of-tree module.
Date: Sun, 21 Sep 2025 13:08:12 +0000
Message-ID: <444428.rc2366223443@nixpkgs.nixlore.dev>
In-Reply-To: <444428.patch.89e781582830@nixpkgs.nixlore.dev>
References: <444428@nixpkgs.nixlore.dev> <444428.patch.89e781582830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444428#discussion_r2366223443
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -235,6 +235,10 @@ in
>          system.fsPackages = [ cfg.package ];
>          services.udev.packages = [ cfg.package ];
>  
> +        boot.extraModulePackages = lib.optionals (!config.boot.kernelPackages.bcachefs.meta.broken) [

IIRC there was a reason not to read meta.broken like this — something to do with cross, maybe?  How about we just don't add a bcachefs attribute to the kernel package set for unsupported versions?  I think that would be cleaner anyway?
