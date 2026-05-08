From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Fri, 08 May 2026 07:03:07 +0000
Message-ID: <515825.rc3206918242@nixpkgs.nixlore.dev>
In-Reply-To: <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r3206918242
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    npm prune --omit=dev --ignore-scripts --no-save
> +    cp -r build/. "$moduleDir/"
> +    cp -r node_modules "$moduleDir/"
> +
> +    mkdir -p "$out/bin"
> +    makeWrapper ${nodejs}/bin/node "$out/bin/elm-watch" \
> +      --add-flags "$moduleDir/index.js"

The `installPhase` hardcodes the module directory (`$out/lib/node_modules/elm-watch`) and wrapper name (`$out/bin/elm-watch`) instead of deriving them from `pname`/`meta.mainProgram`. Using the attribute values (e.g. `finalAttrs.pname`) avoids duplication and reduces the chance of inconsistencies if the package is renamed later.
