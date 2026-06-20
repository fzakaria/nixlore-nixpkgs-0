From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Sat, 20 Jun 2026 19:28:09 +0000
Message-ID: <531798.rc3447387374@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3447387374
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,83 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    for language in css html json; do
> +      server="$out/lib/extensions/$language-language-features/server"
> +      mkdir -p "$server/dist"
> +      cp -r "$language-language-features/server/dist/node" "$server/dist/node"

`install -D` simplifies this. I recommend always using `install` over `cp` for outputs, since it is generally more powerful. That way the diff is smaller if you need to add flags later. No need for `mkdir`, `chmod`, etc.
