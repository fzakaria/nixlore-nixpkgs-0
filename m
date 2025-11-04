From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 04 Nov 2025 12:03:20 +0000
Message-ID: <456329.rc2490249343@nixpkgs.nixlore.dev>
In-Reply-To: <456329.patch.9e97bd0ee61b@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.patch.9e97bd0ee61b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2490249343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/update.sh b/pkgs/development/python-modules/paddlepaddle/update.sh
> @@ -0,0 +1,21 @@
> +#! /usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nix-update common-updater-scripts jq
> +
> +set -eou pipefail
> +
> +nix-update --system=x86_64-linux --url=https://github.com/PaddlePaddle/Paddle --override-filename=pkgs/development/python-modules/paddlepaddle/sources.nix --use-github-releases python313Packages.paddlepaddle || true

Please do not hardcode a python version but rather use python3Packages. Otherwise this might rot over time and stops working when python313Packages no longer exists.
