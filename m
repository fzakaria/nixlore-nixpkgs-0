From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 04 Nov 2025 12:03:47 +0000
Message-ID: <456329.rc2490250392@nixpkgs.nixlore.dev>
In-Reply-To: <456329.patch.9e97bd0ee61b@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.patch.9e97bd0ee61b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2490250392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/update.sh b/pkgs/development/python-modules/paddlepaddle/update.sh
> @@ -0,0 +1,21 @@
> [...]
> +
> +nix-update --system=x86_64-linux --url=https://github.com/PaddlePaddle/Paddle --override-filename=pkgs/development/python-modules/paddlepaddle/sources.nix --use-github-releases python313Packages.paddlepaddle || true
> +
> +latestVersion=$(nix eval --raw --file . python313Packages.paddlepaddle.version)
> +
> +systems=$(nix eval --json -f . python313Packages.paddlepaddle.meta.platforms | jq --raw-output '.[]')
> +for system in $systems; do
> +    for pythonPackages in "python313Packages" "python312Packages"; do

Same here. Ideally we would extract this from the package itself
