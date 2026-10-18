From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Sun, 18 Oct 2026 04:16:40 +0000
Message-ID: <519313.rc4305692060@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3325835772@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3325835772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r4305692060
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
> @@ -19,10 +19,14 @@ stdenv.mkDerivation {
>  
>    src =
>      if open then
> -      fetchFromGitHub {
> +      fetchFromGithubOrNvidia {

This ended as a separate required argument instead of a conditional fetcher: every branch carries nvidia-modprobe, because the module needs it for its udev rules. The open sources are fetched by `fetchFromGithubOrNvidia`, with a `postFetch` that strips the files the two archives do not share.
