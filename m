From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Wed, 06 May 2026 20:41:08 +0000
Message-ID: <514876.rc3197364954@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.aa65d6f3cb27@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.aa65d6f3cb27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3197364954
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/topcom/-/raw/main/system-libs.patch";
> +      sha256 = "sha256-F+1ZtluGL3i+LKWp0poQnx2ZlV5TSp6WSK5yl2FmOP4";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace lib-src/Makefile.am lib-src-reg/Makefile.am src/Makefile.am src-reg/Makefile.am \
> +      --replace-warn '$(includedir)/cddlib' '${cddlib}/include/cddlib'

```suggestion
      --replace-fail '$(includedir)/cddlib' '${lib.getDev cddlib}/include/cddlib'
```
nitpick
