From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 18:58:17 +0000
Message-ID: <467858.rc2590220660@nixpkgs.nixlore.dev>
In-Reply-To: <467858.patch.5b57a7da1237@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev> <467858.patch.5b57a7da1237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#discussion_r2590220660
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frama-c/default.nix b/pkgs/development/ocaml-modules/frama-c/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $OCAMLFIND_DESTDIR
> +    for p in ${framac}/lib/*
> +    do
> +        ln -s $p $OCAMLFIND_DESTDIR/
> +    done

```suggestion
    done
    runHook postInstall
```
