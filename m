From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: use concatMap instead of mapping and filtering
Date: Thu, 14 May 2026 01:14:49 +0000
Message-ID: <519118.rc3238422141@nixpkgs.nixlore.dev>
In-Reply-To: <519118.rc3223818118@nixpkgs.nixlore.dev>
References: <519118@nixpkgs.nixlore.dev> <519118.rc3223818118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519118#discussion_r3238422141
X-GitHub-Login: llakala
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

Done, and got rid of the `let` expr (with a comment to alleviate the readability loss).
