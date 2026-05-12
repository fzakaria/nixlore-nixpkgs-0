From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: use concatMap instead of mapping and filtering
Date: Tue, 12 May 2026 05:01:19 +0000
Message-ID: <519118.rc3223818118@nixpkgs.nixlore.dev>
In-Reply-To: <519118.patch.01d170164d9f@nixpkgs.nixlore.dev>
References: <519118@nixpkgs.nixlore.dev> <519118.patch.01d170164d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519118#discussion_r3223818118
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -127,18 +128,17 @@ lib.makeOverridable (
> [...]
>  
>          extraPathsFrom = lib.optionalString finalAttrs.includeClosures (
>            let
>              pathsForClosure = lib.pipe finalAttrs.chosenOutputs [
> -              (map (p: p.paths))
> -              lib.flatten
> +              (concatMap (p: p.paths))
>                (lib.remove null)

This `lib.remove` operation can also be done in the same `concatMap`, totally eliminating the call to `lib.pipe`:
```nix
pathsForClosure = lib.concatMap (p: if p == null then [ ] else p.paths) finalAttrs.chosenOutputs
```
