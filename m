From: "koverstreet" <koverstreet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: 1.31.0 -> 1.31.3, nixos/bcachefs: Use out-of-tree module.
Date: Mon, 22 Sep 2025 01:43:04 +0000
Message-ID: <444428.rc2366512838@nixpkgs.nixlore.dev>
In-Reply-To: <444428.rc2364487307@nixpkgs.nixlore.dev>
References: <444428@nixpkgs.nixlore.dev> <444428.rc2364487307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444428#discussion_r2366512838
X-GitHub-Login: koverstreet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -235,6 +235,10 @@ in
>          system.fsPackages = [ cfg.package ];
>          services.udev.packages = [ cfg.package ];
>  
> +        boot.extraModulePackages = lib.optionals (!config.boot.kernelPackages.bcachefs.meta.broken) [
> +          config.boot.kernelPackages.bcachefs
> +        ];

Is this going in soon? I'm hoping to write up a general bcachefs announcement soon with migration instructions for everyone, NixOS is the last major distro we're waiting on
