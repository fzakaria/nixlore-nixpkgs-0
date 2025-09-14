From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: correct extra "throw", add missing dates
Date: Sun, 14 Sep 2025 10:57:05 +0000
Message-ID: <442683.rc2347254889@nixpkgs.nixlore.dev>
In-Reply-To: <442683.patch.3d256aaf8adc@nixpkgs.nixlore.dev>
References: <442683@nixpkgs.nixlore.dev> <442683.patch.3d256aaf8adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442683#discussion_r2347254889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1465,34 +1452,32 @@ mapAliases {
> [...]
> +  linux_6_1_hardened = linuxKernel.kernels.linux_6_1_hardened; # Added 2025-08-10
> +  linuxPackages_6_6_hardened = linuxKernel.packages.linux_6_6_hardened; # Added 2025-08-10
> +  linux_6_6_hardened = linuxKernel.kernels.linux_6_6_hardened; # Added 2025-08-10
> +  linuxPackages_6_12_hardened = linuxKernel.packages.linux_6_12_hardened; # Added 2025-08-10
> +  linux_6_12_hardened = linuxKernel.kernels.linux_6_12_hardened; # Added 2025-08-10
> +
> +  linuxPackages_testing_bcachefs = throw "'linuxPackages_testing_bcachefs' has been removed, please use 'linuxPackages_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support"; # Added 2023-11-18, modified 2024-01-09
> +  linux_testing_bcachefs = throw "'linux_testing_bcachefs' has been removed, please use 'linux_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support"; # Added 2023-11-18, modified 2024-01-09

I think we should only put one date here, I think this should be "Converted to throw ..". Otherwise any automation will have trouble (?).
