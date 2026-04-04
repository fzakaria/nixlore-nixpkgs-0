From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 04 Apr 2026 05:58:07 +0000
Message-ID: <500939.rc3035189491@nixpkgs.nixlore.dev>
In-Reply-To: <500939.patch.c9d8b936175c@nixpkgs.nixlore.dev>
References: <500939@nixpkgs.nixlore.dev> <500939.patch.c9d8b936175c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500939#discussion_r3035189491
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp -r node_modules "$moduleDir/"
> +
> +    mkdir -p "$out/bin"
> +    makeWrapper ${nodejs}/bin/node "$out/bin/elm-watch" \
> +      --add-flags "$moduleDir/index.js"
> +
> +    runHook postInstall
> +  '';

Setting `dontNpmInstall = true` and overriding `installPhase` bypasses `buildNpmPackage`’s default `npmInstallHook`, which normally copies the published file set (`npm pack --dry-run`), installs executables from `package.json`, and prunes dev dependencies (`npm prune --omit=dev`). Copying the full build-tree `node_modules` into `$out` can significantly bloat the closure (and may ship dev-only deps). Consider removing the custom `installPhase` and relying on the default hook; if a custom install is required, at least perform an omit=dev prune and copy the packed file list rather than the entire `node_modules` tree.
