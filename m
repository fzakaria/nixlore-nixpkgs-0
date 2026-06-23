From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 23 Jun 2026 15:44:43 +0000
Message-ID: <531798.rc3461031289@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3461031289
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,85 @@
> [...]
> +    runHook preInstall
> +
> +    for language in css html json; do
> +      server="$language-language-features/server/dist/node/''${language}ServerMain.js"
> +      install -Dm644 "$server" \
> +        "$out/lib/extensions/$server"
> +      makeWrapper ${lib.getExe nodejs-slim} "$out/bin/vscode-$language-language-server" \
> +        --add-flags "$out/lib/extensions/$server"

Nit: it's a bit more explicit to prefer `--add-flag` over `--add-flags`.

makeWrapper needs to treat the flags string as a whitespace-separated list when using `--add-flags`, which _can_ lead to footguns. The singular `--add-flag` avoids that complexity.
```suggestion
        --add-flag "$out/lib/extensions/$server"
```
