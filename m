From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 21 Mar 2026 11:36:05 +0000
Message-ID: <493229.rc2969484532@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2969481708@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2969481708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2969484532
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
> @@ -122,30 +145,61 @@ while [[ "$checkPath" != "/" ]]; do
> [...]
> +    # - Hardcoded to /etc/nixos/system.nix
> +    # (default.nix is also searched for backward compatibility)
> +    if resolvedBuildFile="$(findInParents "$PWD" system.nix)"; then
> +        buildFile=$resolvedBuildFile
> +        return 0
> +    elif resolvedBuildFile="$(findInParents "$PWD" default.nix)"; then
> +        buildFile=$resolvedBuildFile
> +        return 0

Ah ok, this is only used when `--attr` is passed? If yes, that is ok.
