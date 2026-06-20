From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Sat, 20 Jun 2026 20:22:38 +0000
Message-ID: <531798.rc3447456918@nixpkgs.nixlore.dev>
In-Reply-To: <531798.rc3447386022@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.rc3447386022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3447456918
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,83 @@
> [...]
> +    mkdir -p "$server"
> +    cp -r "${vscode-extensions.dbaeumer.vscode-eslint}/share/vscode/extensions/dbaeumer.vscode-eslint/server/out" "$server/out"
> +    makeWrapper ${lib.getExe nodejs-slim} "$out/bin/vscode-eslint-language-server" \
> +      --add-flags "$server/out/eslintServer.js"
> +
> +    # Use VSCodium bundled TypeScript
> +    mkdir -p "$out/lib/extensions/node_modules"
> +    cp -r node_modules/typescript "$out/lib/extensions/node_modules/typescript"

I think this one actually does need to be a mkdir + cp, since it's a recursive copy.
