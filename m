From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia_x11_open: fix build
Date: Mon, 02 Mar 2026 15:44:06 +0000
Message-ID: <495704.rc2873161761@nixpkgs.nixlore.dev>
In-Reply-To: <495704.rc2872384675@nixpkgs.nixlore.dev>
References: <495704@nixpkgs.nixlore.dev> <495704.rc2872384675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495704#discussion_r2873161761
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -109,6 +121,7 @@ rec {
>      settingsSha256 = "sha256-F2wmUEaRrpR1Vz0TQSwVK4Fv13f3J9NJLtBe4UP2f14=";
>      persistencedSha256 = "sha256-QCwxXQfG/Pa7jSTBB0xD3lsIofcerAWWAHKvWjWGQtg=";
>      url = "https://developer.nvidia.com/downloads/vulkan-beta-${lib.concatStrings (lib.splitVersion version)}-linux";
> +    patchesOpen = [ kernel_6_19_nvidia_580xx_patch ];

I will use this driver because it provides the Vulkan extensions required for HDR. However, since this patch only applies to this specific variant of the driver, leaving it out is reasonable.
