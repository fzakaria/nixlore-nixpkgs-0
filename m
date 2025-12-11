From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 11 Dec 2025 22:11:59 +0000
Message-ID: <451424.rc2612241755@nixpkgs.nixlore.dev>
In-Reply-To: <451424.rc2607264286@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.rc2607264286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2612241755
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
> @@ -44,11 +44,7 @@ pkgs.releaseTools.sourceTarball {
> [...]
>      echo "generating packages.json"
>  
> -    (
> -      echo -n '{"version":2,"packages":'
> -      NIX_STATE_DIR=$TMPDIR NIX_PATH= nix-env -f $src -qa --meta --json --show-trace --arg config 'import ${./packages-config.nix}'
> -      echo -n '}'
> -    ) | sed "s|$src/||g" | jq -c > packages.json
> +    NIX_STATE_DIR=$TMPDIR NIX_PATH= nix-instantiate --eval --raw --expr "(import ${./packages-info.nix} { lib = import $src/lib; }) (import $src { config = import ${./packages-config.nix};})" | sed "s|$src/||g" | jq -c > packages.json

Needed to import `packages-config.nix` from `$src` as otherwise it can't see nixpkgs.
