From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Sat, 20 Jun 2026 19:25:42 +0000
Message-ID: <531798.rc3447384870@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3447384870
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,83 @@
> [...]
> +      cp -r "$language-language-features/server/dist/node" "$server/dist/node"
> +      makeWrapper ${lib.getExe nodejs-slim} "$out/bin/vscode-$language-language-server" \
> +        --add-flags "$server/dist/node/''${language}ServerMain.js"
> +    done
> +
> +    server="$out/lib/extensions/eslint-language-features/server"
> +    mkdir -p "$server"
> +    cp -r "${vscode-extensions.dbaeumer.vscode-eslint}/share/vscode/extensions/dbaeumer.vscode-eslint/server/out" "$server/out"

Ditto.
