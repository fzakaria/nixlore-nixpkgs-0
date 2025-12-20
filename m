From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Sat, 20 Dec 2025 18:45:12 +0000
Message-ID: <471079.rc2637270964@nixpkgs.nixlore.dev>
In-Reply-To: <471079.r3601224329@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.r3601224329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r2637270964
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-ark.nix b/pkgs/development/r-modules/wrapper-ark.nix
> @@ -0,0 +1,38 @@
> [...]
> +      priority = (ark.meta.priority or lib.meta.defaultPriority) - 1;
> +    };
> +  }
> +  ''
> +    makeWrapper "${ark}/bin/ark" "$out/bin/ark" \
> +      --prefix "R_HOME" ":" "${R}/lib/R" \
> +      --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE" \
> +  ''

We should consider including jupyter since it's what you're probably going to use with ark and then make sure we always point to a kernel.json that has the right set of packages for that specific wrapper instance.

```suggestion
  ''
    mkdir -p $out/share

    makeWrapper "${ark}/bin/ark" "$out/bin/ark" \
      --prefix "R_HOME" ":" "${R}/lib/R" \
      --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE"

    JUPYTER_PATH=$out/share $out/bin/ark --install > /dev/null
    cat $out/share/kernels/ark/kernel.json \
      | jq --arg R_HOME "${R}/lib/R" '.env["R_HOME"] = $R_HOME' \
      | jq --arg R_LIBS_SITE "$R_LIBS_SITE" '.env["R_LIBS_SITE"] = $R_LIBS_SITE' > kernel.tmp
    mv kernel.tmp $out/share/kernels/ark/kernel.json

    # TODO: should probably use lib.getBin or getExe?
    makeWrapper ${jupyter}/bin/jupyter $out/bin/jupyter \
      --set JUPYTER_PATH $out/share
  ''
```
With this

```
nix-shell 'pkgs.arkWrapper.override { packages = with pkgs.rPackages; [ httr ];}'

# separate environment without httr.
nix-shell 'pkgs.arkWrapper.override { packages = with pkgs.rPackages; [ haven ];}'
``` 
`jupyter notebook` works and the environments are isolated. Does ark work with other tools like ipython? Maybe we can make this more generic if it should work with other tools?
