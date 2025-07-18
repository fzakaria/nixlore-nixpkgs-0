From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 25.1.7 -> 25.2.0
Date: Fri, 18 Jul 2025 08:44:15 +0000
Message-ID: <425843.rc2215435302@nixpkgs.nixlore.dev>
In-Reply-To: <425843.patch.ed269e9fcddd@nixpkgs.nixlore.dev>
References: <425843@nixpkgs.nixlore.dev> <425843.patch.ed269e9fcddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425843#discussion_r2215435302
X-GitHub-Login: alyssais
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

We're doing way more work here than we need to. Meson supports a `MESON_PACKAGE_CACHE` environment variable, pointing to a directory of tarballs, which can be symlinks. See https://spectrum-os.org/git/spectrum/tree/tools/default.nix?id=cf7c311bd1ec6e7283e0a65d65b2e7ea587bb49e#n83 (which is also worse than it needs to be because it predates the existence of that environment variable).
