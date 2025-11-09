From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Sun, 09 Nov 2025 18:58:21 +0000
Message-ID: <442943.c3508682824@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#issuecomment-3508682824
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > ... Perhaps?... if ya can point me to the instructions, and it ain't too much trouble, I may be able to convert and after it looks good squash the Git-commit-churn ;-)
> > 
> > 
> > [`master`/doc/languages-frameworks/javascript.section.md#buildnpmpackage-javascript-buildnpmpackage](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md?rgh-link-date=2025-11-09T00%3A37%3A56Z#buildnpmpackage-javascript-buildnpmpackage) has the instructions for packages that rely on npm, and if you scroll down you'll see instructions for pnpm- and yarn-based packages.
> 
> Thanks!!!
> 
> Seems the Prettier main package provides a [`yarn.lock`](https://github.com/prettier/prettier/blob/main/yarn.lock?rgh-link-date=2025-11-09T00%3A37%3A56Z) so I may lean towards that though, as it has been a bit and I made some questionable coding choices to inject plugins, it may take me a _bit_ to catch-up to whatever my past self was thinkin' x-)
> 
> Edit; I've got issues, skill issues x-)
> 
> > `SyntaxError: Unknown token: { line: 3, col: 2, type: 'INVALID', value: undefined } 3:2 in lockfile`
> 
> Tried copy/pastying the examples provided by [`javascript.section.md` -> Yarn](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md?rgh-link-date=2025-11-09T00%3A37%3A56Z#yarn-javascript-yarn) with something like;
> 
> ```nix
> let
>   gitpkgs = import /home/s0ands0/git/hub/NixOS/nixpkgs/wt/prettier-plugins-official { };
> in
> {
>   lib ? gitpkgs.lib,
>   stdenv ? gitpkgs.stdenv,
>   fetchFromGitHub ? gitpkgs.fetchFromGitHub,
>   fetchYarnDeps ? gitpkgs.fetchYarnDeps,
>   yarnConfigHook ? gitpkgs.yarnConfigHook,
>   yarnBuildHook ? gitpkgs.yarnBuildHook,
>   yarnInstallHook ? gitpkgs.yarnInstallHook,
>   nodejs ? gitpkgs.nodejs,
>   plugins ? [ ],
> }:
> stdenv.mkDerivation (finalAttrs: {
>   pname = "prettier";
>   version = "3.6.2";
> 
>   src = fetchFromGitHub {
>     owner = "prettier";
>     repo = "prettier";
>     tag = finalAttrs.version;
>     hash = "sha256-uMLRFBZP7/42R6nReONcb9/kVGCn3yGHLcLFajMZLmQ=";
>   };
> 
>   yarnOfflineCache = fetchYarnDeps {
>     yarnLock = finalAttrs.src + "/yarn.lock";
>     hash = "";
>   };
> 
>   nativeBuildInputs = [
>     yarnConfigHook
>     yarnBuildHook
>     yarnInstallHook
>     nodejs
>   ];
> 
>   meta = {
>     changelog = "https://github.com/prettier/prettier/blob/${finalAttrs.version}/CHANGELOG.md";
>     description = "Code formatter";
>     homepage = "https://prettier.io/";
>     license = lib.licenses.mit;
>     mainProgram = "prettier";
>     maintainers = with lib.maintainers; [
>       l0b0
>       S0AndS0
>     ];
>   };
> })
> ```
> 
> ... but, running `nix-build pkgs/by-name/pr/prettier/package.nix` was no joy :-|
> 
> And checking the "Full logs" didn't illuminate why `fetchYarnDeps` ain't happy, just a stack trace that doesn't point to the full `yarn.lock` path it thinks its reading;
> 
> ```
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> SyntaxError: Unknown token: { line: 3, col: 2, type: 'INVALID', value: undefined } 3:2 in lockfile
>     at Parser.unexpected (/nix/store/afvd0gfvjr417337rsya4ixqh3w9vj5l-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:5064:11)
>     at Parser.parse (/nix/store/afvd0gfvjr417337rsya4ixqh3w9vj5l-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:5193:14)
>     at parse (/nix/store/afvd0gfvjr417337rsya4ixqh3w9vj5l-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:5262:17)
>     at module.exports.exports.default (/nix/store/afvd0gfvjr417337rsya4ixqh3w9vj5l-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:4835:96)
>     at prefetchYarnDeps (/nix/store/afvd0gfvjr417337rsya4ixqh3w9vj5l-prefetch-yarn-deps/libexec/index.js:159:29)
>     at main (/nix/store/afvd0gfvjr417337rsya4ixqh3w9vj5l-prefetch-yarn-deps/libexec/index.js:204:11)
> ```
> 
> I like the idea of yarn, especially if it acktually reduces the grossness needed to inject plugins, but at this point I kinda prefer something that works; even if it lurches x-)

Prettier uses yarn berry, so you want to scroll down to the Yarn Berry section below that and use that instead. You'll have to provide your own buildPhase and installPhase but otherwise should be similar.
