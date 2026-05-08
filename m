From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 22:54:09 +0000
Message-ID: <514876.rc3211766572@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3211766572
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +          msolve
> +          nauty
> +          normaliz
> +          openssl
> +          singular
> +          topcom
> +        ]
> +      }

```suggestion
      } \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          cddlib
          flint
          givaro
          glpk
          mpfi
          mpfr
          mpsolve
          msolve
          normaliz
          ntl
          singular
        ]
      }
```
These are all the libraries I think we can reasonably expect `ForeignFunctions.m2` to work with "out of the box". (And they're already in the build closure anyway.)
