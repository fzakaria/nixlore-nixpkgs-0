From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 23 Jun 2026 15:46:39 +0000
Message-ID: <531798.rc3461043715@nixpkgs.nixlore.dev>
In-Reply-To: <531798.rc3447386022@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.rc3447386022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3461043715
X-GitHub-Login: MattSturgeon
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

One option is `cp -a` instead of `-r`, as `-a` preserves timestamps, permissions, etc. But `-r` _is_ pretty commonly used in Nixpkgs.
