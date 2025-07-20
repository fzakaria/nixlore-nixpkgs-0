From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-papirus-folders: 0-unstable-2023-08-02 -> 0-unstable-2024-08-06
Date: Sun, 20 Jul 2025 19:04:50 +0000
Message-ID: <426978.rc2217921341@nixpkgs.nixlore.dev>
In-Reply-To: <426978.patch.e06e3d5d137b@nixpkgs.nixlore.dev>
References: <426978@nixpkgs.nixlore.dev> <426978.patch.e06e3d5d137b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426978#discussion_r2217921341
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
> @@ -31,27 +33,43 @@ let
> [...]
> +      getent
> +    ];
>  
>      postPatch = ''
> +      # Copy the upstream papirus-folders script (pinned), per papirus-folders documentation
> +      cp ${papirus-folders-script} ./papirus-folders
> +      chmod +x ./papirus-folders
>        patchShebangs ./papirus-folders

Likewise, this can be done within `fetchurl`'s `postFetch` script.

Although, I'm guessing a copy or symlink is still needed if this script is used later in the build. A symlink would be preferred, if possible.
