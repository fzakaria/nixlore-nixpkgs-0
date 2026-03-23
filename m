From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Mon, 23 Mar 2026 22:45:44 +0000
Message-ID: <497946.rc2978034245@nixpkgs.nixlore.dev>
In-Reply-To: <497946.patch.e8db3457165a@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.patch.e8db3457165a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2978034245
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +        args.buildPhase or ''
> +          runHook preBuild
> +
> +          local targets="${lib.concatStringsSep " " buildTargets}"
> +          echo "buildLakePackage: building ''${targets:-default targets}"
> +
> +          lake build --no-ansi $targets
> +

```suggestion

          ${lib.optionalString isLibrary ''
            # Build static library targets so that all modules get their
            # compiled C object files (.c.o.export).  The default `lake build`
            # only produces .c.o.export for modules reachable from the default
            # targets, but downstream executable packages need .c.o.export
            # for every imported module when linking.
            #
            # When buildTargets is set we use those; otherwise we extract the
            # defaultTargets list from lakefile.toml.
            local staticLibs="$targets"
            if [ -z "$staticLibs" ] && [ -f lakefile.toml ]; then
              staticLibs=$(sed -n 's/^defaultTargets *= *\[//p' lakefile.toml \
                | tr -d '"]' | tr ',' '\n' | sed 's/^ *//')
            fi
            for lib in $staticLibs; do
              echo "buildLakePackage: building $lib:static for complete .c.o coverage"
              lake build --no-ansi "$lib:static" || true
            done
          ''}
```
