From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Mon, 23 Mar 2026 23:56:57 +0000
Message-ID: <497946.rc2978259790@nixpkgs.nixlore.dev>
In-Reply-To: <497946.patch.e8db3457165a@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.patch.e8db3457165a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2978259790
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +        );
> +
> +      passthru = passthru // {
> +        inherit computedLakeDeps lean4 allLeanDeps;
> +        lakePackageName = leanPackageName;
> +        # Canonicalize overrideLakeDepsAttrs as an attribute overlay,
> +        # following the same pattern as buildGoModule's overrideModAttrs.
> +        overrideLakeDepsAttrs = lib.toExtension overrideLakeDepsAttrs;

```suggestion
        overrideLakeDepsAttrs = lib.toExtension overrideLakeDepsAttrs;
        
        # A ready-to-use dev shell.  Enter with `nix-shell -A package.devShell`
        # or reference it in your own mkShell via `inputsFrom`.
        # Lake will find all nix-built dependencies directly in the nix store
        # via .lake/package-overrides.json — no fetching or rebuilding.
        devShell =
          let
            overridesJson = builtins.toJSON {
              schemaVersion = "1.1.0";
              packages = builtins.map (dep: {
                type = "path";
                name = dep.passthru.lakePackageName or dep.pname;
                inherited = false;
                configFile = "lakefile";
                dir = "${dep}";
              }) allLeanDeps;
            };
          in
          mkShell {
            inputsFrom = [ finalAttrs.finalPackage ];
            shellHook = ''
              _lake_root="$PWD"
              while [ "$_lake_root" != / ] && ! [ -f "$_lake_root/lakefile.toml" ] && ! [ -f "$_lake_root/lakefile.lean" ]; do
                _lake_root="$(dirname "$_lake_root")"
              done
              if [ "$_lake_root" = / ]; then _lake_root="$PWD"; fi
              mkdir -p "$_lake_root/.lake"
              cat > "$_lake_root/.lake/package-overrides.json" <<'LAKE_OVERRIDES_EOF'
              ${overridesJson}
              LAKE_OVERRIDES_EOF
            '';
          };
```
