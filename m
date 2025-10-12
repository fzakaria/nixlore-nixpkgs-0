From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Sun, 12 Oct 2025 18:41:44 +0000
Message-ID: <444225.c3395209792@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3395209792
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for the patch @harvidsen.

check duckdb version==duckdb-python version (`1.4.1`)
### Test
```bash
mkdir -p .dev && cat > .dev/flake.nix <<'EOF'
{
  outputs = { self }:
    let
      forAllSystems = f: builtins.listToAttrs (map (s: { name = s; value = f s; })
        [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ]);
    in {
      devShells = forAllSystems (system: {
        default = (import ../. { inherit system; }).mkShell {
          packages = [ ((import ../. { inherit system; }).python3.withPackages (ps: [ ps.duckdb ])) ];
          shellHook = ''
            echo "testing duckdb from current branch..."
            python -c "import duckdb; print(f'DuckDB version: {duckdb.version()}')"
            echo ""
            echo "cleanup: git restore --staged .dev/flake.nix && rm -rf .dev/"
          '';
        };
      });
    };
}
EOF
git add .dev/flake.nix
nix develop .dev
```
### Test output
```console
nixpkgs on  duckdb-132-140 [$+?]
❮ mkdir -p .dev && cat > .dev/flake.nix <<'EOF'
{
  outputs = { self }:
    let
      forAllSystems = f: builtins.listToAttrs (map (s: { name = s; value = f s; })
        [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ]);
    in {
      devShells = forAllSystems (system: {
        default = (import ../. { inherit system; }).mkShell {
          packages = [ ((import ../. { inherit system; }).python3.withPackages (ps: [ ps.duckdb ])) ];
          shellHook = ''
            echo "testing duckdb from current branch..."
            python -c "import duckdb; print(f'DuckDB version: {duckdb.version()}')"
            echo ""
            echo "cleanup: git restore --staged .dev/flake.nix && rm -rf .dev/"
          '';
        };
      });
    };
}
EOF
git add .dev/flake.nix
nix develop .dev
Testing DuckDB from PR branch...
DuckDB version: 1.4.1 (with duckdb 1.4.1)

To cleanup: git restore --staged .dev/flake.nix && rm -rf .dev/
bash-5.3$ python
Python 3.13.7 (main, Aug 14 2025, 11:12:11) [Clang 21.1.1 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import duckdb; print(f'DuckDB version: {duckdb.version()}')
DuckDB version: 1.4.1 (with duckdb 1.4.1)
>>> quit()
bash-5.3$ exit
exit
```
### Cleanup
```bash
git restore --staged .dev/flake.nix && rm -rf .dev/
```
Seems to work correctly now.
