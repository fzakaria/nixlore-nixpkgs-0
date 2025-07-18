From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 25.1.7 -> 25.2.0
Date: Fri, 18 Jul 2025 09:10:05 +0000
Message-ID: <425843.rc2215516796@nixpkgs.nixlore.dev>
In-Reply-To: <425843.rc2215435302@nixpkgs.nixlore.dev>
References: <425843@nixpkgs.nixlore.dev> <425843.rc2215435302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425843#discussion_r2215516796
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -117,40 +117,26 @@
> [...]
> +      mkdir -p $outDir
> +      tar -C $outDir -xf ${fetchCrate (dep // { unpack = false; })} --strip-components=1
> +      cp $wrapDir/meson.build $outDir
> +
> +      for patch in $wrapDir/*.patch; do
> +        patch -d $outDir -i $(readlink -f $patch) -p1
> +      done
> +    )

OK that does make it significantly less cursed.
