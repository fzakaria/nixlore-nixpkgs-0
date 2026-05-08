From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Fri, 08 May 2026 04:37:11 +0000
Message-ID: <515825.rc3206301344@nixpkgs.nixlore.dev>
In-Reply-To: <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r3206301344
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook preInstall
> +
> +    local moduleDir="$out/lib/node_modules/elm-watch"
> +    mkdir -p "$moduleDir"
> +
> +    npm prune --omit=dev ----ignore-scripts --no-save
> +    cp -r build/. "$moduleDir/"
> +    cp -r node_modules "$moduleDir/"

`npm prune` is invoked with `----ignore-scripts` (four dashes), which is not a valid npm flag and will cause the install phase to fail. Use `--ignore-scripts` (and consider reusing `npmFlags`/`npmPruneFlags` so the setting stays consistent across npm commands).
