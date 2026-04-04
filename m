From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 04 Apr 2026 05:58:08 +0000
Message-ID: <500939.rc3035189498@nixpkgs.nixlore.dev>
In-Reply-To: <500939.patch.c9d8b936175c@nixpkgs.nixlore.dev>
References: <500939@nixpkgs.nixlore.dev> <500939.patch.c9d8b936175c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500939#discussion_r3035189498
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "`elm make` in watch mode. Fast and reliable";
> +    homepage = "https://github.com/lydell/elm-watch";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];
> +    mainProgram = "elm-watch";
> +    platforms = lib.platforms.all;

`platforms = lib.platforms.all` is likely too broad for a Node-based package and can cause evaluation/build attempts on unsupported platforms. `buildNpmPackage` already defaults `meta.platforms` to `nodejs.meta.platforms` when not set; consider dropping this override (or constraining it to the NodeJS-supported platforms) to avoid overstating support.
```suggestion

```
