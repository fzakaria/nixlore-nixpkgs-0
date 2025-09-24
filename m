From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Wed, 24 Sep 2025 07:35:19 +0000
Message-ID: <440834.rc2374767865@nixpkgs.nixlore.dev>
In-Reply-To: <440834.patch.b20f0f81815d@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.patch.b20f0f81815d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2374767865
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mft/package.nix b/pkgs/by-name/mf/mft/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir $out
> +    for deb in DEBS/*.deb;do
> +      ar x $deb
> +      tar xvf data.tar.xz
> +      [ -d etc ] && rsync -avz etc $out
> +      rsync -avz usr/ $out

Why did you use rsync here?
