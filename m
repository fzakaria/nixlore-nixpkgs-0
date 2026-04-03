From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Fri, 03 Apr 2026 21:27:17 +0000
Message-ID: <504293.rc3034448953@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3033067567@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3033067567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3034448953
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -166,13 +176,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            applyPatches {
> +              inherit (finalAttrs) src patches;
> +              name = "${finalAttrs.pname}-${finalAttrs.version}-patched";
> +            };
> +        hash = "sha256-MTyoc8ozrCi3W0CXmxyLpyU8v+vlUjcbLnv/1ev/Qqo=";
> +      })
> +    else
> +      null;

I think `sed`ing the build script & adding dependencies to manually track is worse as even upstream has recognized the issue we had to hack around—& I would argue [the patch](https://github.com/processone/ejabberd/pull/4558) unblocking the build while allowing Nix users to opt it/out is important (tho maybe waiting til it is merged makes more sense).

I’m actively already using this patch to test out the feature for my use case which I why I want it working without sending useless jQuery to my users (my users will be on metered mobile data). I can continue using this patch for my own setup until the next release, but I think this npm-based solution is going to be the easiest to manage long term as @adamcstephens was also suggesting—even if I hate Node.js now needing to be a `nativeBuildInputs` (otherwise trying to keep sync with their front-end deps is going to be unfun).

I’m not really sure what is wrong with this code block tho as it does exactly what it needs to do: 1) don’t pull in Node.js/npm if not used/needed (currently just `withBootstrap`), 2) use the `package*.json` files from the `src`, 3) patch the source if there are patches since AFAICT, there is no `finalAttrs.finalResolvedSrc`. Even if/when merged & with a new release, I don’t know that this block would want to change.
