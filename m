From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 02 May 2026 10:48:02 +0000
Message-ID: <515825.rc3176521419@nixpkgs.nixlore.dev>
In-Reply-To: <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r3176521419
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p "$moduleDir"
> +
> +    cp -r build/. "$moduleDir/"
> +    cp -r node_modules "$moduleDir/"
> +
> +    mkdir -p "$out/bin"
> +    makeWrapper ${nodejs}/bin/node "$out/bin/elm-watch" \
> +      --add-flags "$moduleDir/index.js"

Custom installPhase copies the build-time `node_modules` directly into `$out` without running `npm prune --omit=dev` (which the standard `npmInstallHook` would do). This will ship devDependencies and can significantly inflate closure size. Consider calling `npmInstallHook` (as in pkgs/by-name/mo/mongosh/package.nix) and then adding the wrapper in `postInstall`, or explicitly pruning before copying `node_modules` into `$out`.
