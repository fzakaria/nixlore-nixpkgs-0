From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Fri, 29 May 2026 18:54:14 +0000
Message-ID: <519313.rc3326330357@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3325860018@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3325860018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3326330357
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -84,6 +86,8 @@ let
>          # github and nvidia use different compression algorithms,
>          # use an invalid file extension to force detection.
>          extension = "tar.??";
> +        # do not try to retry 4xx errors
> +        curlOptsList = [ "--no-retry-all-errors" ];

Without this option, curl does retry 4xx errors. I referred to https://github.com/NixOS/nixpkgs/blob/225a83714962c38f0dfe01b06d3ab161b7815a91/pkgs/applications/editors/jetbrains/source/build.nix#L176-L184 for this.
