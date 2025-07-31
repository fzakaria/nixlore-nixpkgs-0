From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-papirus-folders: 0-unstable-2023-08-02 -> 0-unstable-2024-08-06
Date: Thu, 31 Jul 2025 22:34:05 +0000
Message-ID: <426978.rc2246512714@nixpkgs.nixlore.dev>
In-Reply-To: <426978.rc2217921341@nixpkgs.nixlore.dev>
References: <426978@nixpkgs.nixlore.dev> <426978.rc2217921341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426978#discussion_r2246512714
X-GitHub-Login: Sewer56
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

It was needed, unfortunately I couldn't call `patchShebangs` from postFetch.
I was able to clean up a bit by fetchUrl with `executable = true` though, thanks.
