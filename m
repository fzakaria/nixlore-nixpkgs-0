From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-escape-string
Date: Sun, 01 Feb 2026 15:15:37 +0000
Message-ID: <485828.rc2751362839@nixpkgs.nixlore.dev>
In-Reply-To: <485828.rc2750748648@nixpkgs.nixlore.dev>
References: <485828@nixpkgs.nixlore.dev> <485828.rc2750748648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485828#discussion_r2751362839
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
> @@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Yes, this is really how upstream expects packaging to look like ¯\_(ツ)_/¯.
>      # https://github.com/EdgeTX/edgetx/wiki/Build-Instructions-under-Ubuntu-20.04#building-companion-simulator-and-radio-simulator-libraries
> -    for plugin in "$''\{targetsToBuild[@]''\}"
> +    for plugin in "${targetsToBuild[@]}"

Thanks, yeah, it was late, I woke up this morning and I had found the answer. Thanks, I'll rebase and fix this one.
