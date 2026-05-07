From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Thu, 07 May 2026 15:16:00 +0000
Message-ID: <515825.rc3202571719@nixpkgs.nixlore.dev>
In-Reply-To: <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r3202571719
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    local moduleDir="$out/lib/node_modules/elm-watch"
> +    mkdir -p "$moduleDir"
> +
> +    npm prune --omit=dev

`installPhase` runs `npm prune` without passing `--ignore-scripts` (or reusing `$npmFlags`). `npm prune` can run lifecycle scripts (pre/post-prune), which defeats the intent of `npmFlags = [ "--ignore-scripts" ];` and can introduce non-reproducible behavior during the build. Consider invoking prune with `--ignore-scripts` (and ideally `--no-save`, like the standard npmInstallHook) or reusing the hook’s prune invocation flags.
