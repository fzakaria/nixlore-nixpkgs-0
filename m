From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Sat, 30 May 2026 05:55:24 +0000
Message-ID: <519313.rc3328256957@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3325835772@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3325835772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3328256957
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

Here’s a workaround: we can assume that if modprobeSha256 isn’t specified, the user is still using the old hash, so we’ll just use fetchFromGitHub.
