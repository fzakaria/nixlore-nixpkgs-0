From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: Disable in-tree module.
Date: Mon, 13 Oct 2025 09:44:15 +0000
Message-ID: <451474.rc2425734568@nixpkgs.nixlore.dev>
In-Reply-To: <451474.patch.5189f690c7e1@nixpkgs.nixlore.dev>
References: <451474@nixpkgs.nixlore.dev> <451474.patch.5189f690c7e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451474#discussion_r2425734568
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/latest-kernel.nix b/nixos/modules/installer/cd-dvd/latest-kernel.nix
> @@ -2,6 +2,7 @@
>  {
>    boot.kernelPackages = pkgs.linuxPackages_latest;
>    boot.supportedFilesystems.zfs = false;
> +  boot.supportedFilesystems.bcachefs = true;

Don't we risk the same problem as with ZFS where bcachefs doesn't support a new kernel upon release?
