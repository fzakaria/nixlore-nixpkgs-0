From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kilocode-cli: 0.18.0 -> 0.25.1
Date: Tue, 20 Jan 2026 10:38:27 +0000
Message-ID: <480657.rc2707768069@nixpkgs.nixlore.dev>
In-Reply-To: <480657.patch.7f9f9be2c0d3@nixpkgs.nixlore.dev>
References: <480657@nixpkgs.nixlore.dev> <480657.patch.7f9f9be2c0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480657#discussion_r2707768069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kilocode-cli/package.nix b/pkgs/by-name/ki/kilocode-cli/package.nix
> @@ -50,8 +64,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
> +      echo "3. Copy the 'got: sha256-' value back into the npmDepsHash field"
> +      exit 1
> +    fi
> +    export npm_config_cache="$npmDeps"
> +    export npm_config_offline="true"
> +    export npm_config_progress="false"
> +    (cd ./cli/.dist && npm ci --omit=dev --ignore-scripts && patchShebangs node_modules && if [ -d node_modules/@vscode/ripgrep ]; then mkdir -p node_modules/@vscode/ripgrep/bin && ln -s ${lib.getExe ripgrep} node_modules/@vscode/ripgrep/bin/rg; fi && npm rebuild)

```suggestion
    (
      cd ./cli/.dist
      npm ci --omit=dev --ignore-scripts
      patchShebangs node_modules
      if [ -d node_modules/@vscode/ripgrep ]; then
        mkdir -p node_modules/@vscode/ripgrep/bin
        ln -s ${lib.getExe ripgrep} node_modules/@vscode/ripgrep/bin/rg
      fi
      npm rebuild
    )
```
