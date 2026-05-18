From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: switch to binaries from npm
Date: Mon, 18 May 2026 09:13:50 +0000
Message-ID: <521496.rc3257686583@nixpkgs.nixlore.dev>
In-Reply-To: <521496.patch.1d1f55b868ef@nixpkgs.nixlore.dev>
References: <521496@nixpkgs.nixlore.dev> <521496.patch.1d1f55b868ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521496#discussion_r3257686583
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
> @@ -1,90 +1,101 @@
> [...]
> +            x86_64-linux = "sha256-5B2QchBO9Cb/KJI8FN0Jnatr9daw3Xqb99pOjkLEurQ=";
> +            aarch64-linux = "sha256-M+S+qoGalRunTB+LCV9fDKite335l0ch+dSc5mSOVBo=";
> +            x86_64-darwin = "sha256-RL0+ION5ddP0Ju7iUzJKpIhN41CBSuBVE2z4p00kIiU=";
> +            aarch64-darwin = "sha256-g/a3zFLLBdIMGNx2tJqeBXcOlO32ebMvKoUkBEFoJPI=";
> +          }
> +          .${_system};
> +      }
> +    ) platforms;

nit: usually the `_` prefix to a variable means that the variable goes unused (this is for static analysis tools really) but here it is used. so we could rename it to something like `system'` or any better options you may have
```suggestion
    sources = lib.mapAttrs (
      system': platform:
      fetchurl {
        url = "https://static.ampcode.com/cli/${finalAttrs.version}/amp-${platform}.gz";
        hash =
          {
            x86_64-linux = "sha256-5B2QchBO9Cb/KJI8FN0Jnatr9daw3Xqb99pOjkLEurQ=";
            aarch64-linux = "sha256-M+S+qoGalRunTB+LCV9fDKite335l0ch+dSc5mSOVBo=";
            x86_64-darwin = "sha256-RL0+ION5ddP0Ju7iUzJKpIhN41CBSuBVE2z4p00kIiU=";
            aarch64-darwin = "sha256-g/a3zFLLBdIMGNx2tJqeBXcOlO32ebMvKoUkBEFoJPI=";
          }
          .${system'};
      }
    ) platforms;
```
