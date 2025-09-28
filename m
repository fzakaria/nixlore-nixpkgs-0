From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 28 Sep 2025 14:53:23 +0000
Message-ID: <439258.rc2386031113@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2386031113
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,309 @@
> [...]
> +
> +    # Patch /usr paths
> +    + ''
> +      for i in "$out/bin/"*; do
> +        test ! -h "$i" || continue
> +        isScript "$i" || continue
> +        substituteInPlace "$i" \
> +          --replace-fail '="/usr' '="/${placeholder "out"}'

Doesn't this yield paths that start with `//`?
