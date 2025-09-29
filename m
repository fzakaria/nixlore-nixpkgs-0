From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-kernel-module: Nest within bcachefs-tools
Date: Mon, 29 Sep 2025 21:38:36 +0000
Message-ID: <446975.rc2389329936@nixpkgs.nixlore.dev>
In-Reply-To: <446975.rc2388258603@nixpkgs.nixlore.dev>
References: <446975@nixpkgs.nixlore.dev> <446975.rc2388258603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446975#discussion_r2389329936
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -178,8 +178,15 @@ let
> [...]
> -    description = "Configured Bcachefs userspace package.";
> +  options.boot.bcachefs = {
> +    package = lib.mkPackageOption pkgs "bcachefs-tools" { };
> +
> +    modulePackage = lib.mkOption {
> +      type = lib.types.package;
> +      # See NOTE in linux-kernels.nix
> +      default = config.boot.kernelPackages.callPackage cfg.package.kernelModule { };

This is an internal option. It's not meant for people to use themselves. It does not show up in documentation, its purpose is self explanatory, and your example isn't helpful anyway since it's not something you'd actually do.
