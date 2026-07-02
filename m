From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] c3nav: init at 39c3; nixos/c3nav: init
Date: Thu, 02 Jul 2026 13:09:23 +0000
Message-ID: <534671.rc3513248157@nixpkgs.nixlore.dev>
In-Reply-To: <534671.patch.ec0a0af8da38@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev> <534671.patch.ec0a0af8da38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671#discussion_r3513248157
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c3/c3nav/package.nix b/pkgs/by-name/c3/c3nav/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    cp -r src/c3nav $out/${pythonPackages.python.sitePackages}/c3nav
> +    cp src/manage.py $out/bin/c3nav-manage
> +
> +    pushd $out/${pythonPackages.python.sitePackages}/c3nav
> +    PYTHONPATH=$PYTHONPATH:$PWD/.. python $out/bin/c3nav-manage collectstatic -l --no-input
> +    PYTHONPATH=$PYTHONPATH:$PWD/.. python $out/bin/c3nav-manage compress
> +    rm -r ../data
> +    popd

```suggestion
  (
    cd "$out/${pythonPackages.python.sitePackages}/c3nav"

    export PYTHONPATH="$PYTHONPATH:$PWD/.."

    python "$out/bin/c3nav-manage" collectstatic --link --no-input
    python "$out/bin/c3nav-manage" compress

    rm -r ../data
  )
```
