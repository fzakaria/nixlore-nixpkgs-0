From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 02:16:05 +0000
Message-ID: <514876.rc3212229059@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3212229059
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    "WGET=yes"
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${cddlib}/include/cddlib";
> +
> +  enableParallelBuilding = true;
> +
> +  preBuild = lib.optionalString downloadDocs "cp ${finalAttrs.docs} ../tarfiles/${finalAttrs.docs.name}";

```suggestion
  preBuild = lib.optionalString downloadDocs '';
    ln -s ${finalAttrs.docs} ../tarfiles/${finalAttrs.docs.name}
    make -C libraries all-in-Macaulay2-docs
  '';
```
(This suggestion is more a matter of personal preference than the others so feel free to ignore.)

I found passing `--enable-downloads`, `--enable-documentation=download` and `WGET=yes` above, even though we don't download anything during the build, not so pretty.

Adding this `make -C libraries all-in-Macaulay2-docs` step in `preBuild` seems to do the trick, while allowing us to avoid all of the above flags as long as we pass `--disable-download` instead.
