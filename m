From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 17:25:43 +0000
Message-ID: <514876.rc3210275124@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3210275124
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    # remove packages that don't work with Nix (any package tied to ForeignFunctions.m2)
> +    ./packages.patch
> +  ];
> +
> +  patchFlags = [
> +    "-p2"
> +  ];
> +

```suggestion
  postPatch = ''
    sed -i 's/AC_SUBST(REL,.*uname -r.*)/AC_SUBST(REL,"")/' configure.ac
  '';
```
I saw the Linux kernel version of my laptop showing up during the `configurePhase` and ending up in `include/configuration` (and eventually hidden away inside `$out/bin/M2-binary`), which makes the build not reproducible.

I'm not sure if this is the best way to deal with it.
