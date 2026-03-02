From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia_x11_open: fix build
Date: Mon, 02 Mar 2026 13:15:36 +0000
Message-ID: <495704.rc2872384675@nixpkgs.nixlore.dev>
In-Reply-To: <495704.patch.03c9f3e59144@nixpkgs.nixlore.dev>
References: <495704@nixpkgs.nixlore.dev> <495704.patch.03c9f3e59144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495704#discussion_r2872384675
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -109,6 +121,7 @@ rec {
>      settingsSha256 = "sha256-F2wmUEaRrpR1Vz0TQSwVK4Fv13f3J9NJLtBe4UP2f14=";
>      persistencedSha256 = "sha256-QCwxXQfG/Pa7jSTBB0xD3lsIofcerAWWAHKvWjWGQtg=";
>      url = "https://developer.nvidia.com/downloads/vulkan-beta-${lib.concatStrings (lib.splitVersion version)}-linux";
> +    patchesOpen = [ kernel_6_19_nvidia_580xx_patch ];

You can leave out this one, nobody should expect this driver to work the bleeding edge kernels.
