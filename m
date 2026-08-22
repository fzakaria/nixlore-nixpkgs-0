From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage,fetchNpmDeps: customization/override improvements
Date: Sat, 22 Aug 2026 19:27:12 +0000
Message-ID: <547157.rc3836829387@nixpkgs.nixlore.dev>
In-Reply-To: <547157.patch.4920e5204514@nixpkgs.nixlore.dev>
References: <547157@nixpkgs.nixlore.dev> <547157.patch.4920e5204514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547157#discussion_r3836829387
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -12,15 +12,10 @@ lib.extendMkDerivation {
>  
>    extendDrvArgs =
>      finalAttrs:
> +    let
> +      name = finalAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
> +    in

This is a bit useless as `finalAttrs.name` will always be set regardless of what is done. So the `or` path will never be taken.

I don't see any reason to specify `name`, `pname`, or `version` optionally in derivation builder pattern matches, unless `pname` and `version` is being forced to be specified  (which I do prefer, but it's too late now unless we do something like `assert (npmDepsFetcherVersion > 2) -> args ? pname`. Otherwise its just duplicating what `mkDerivation` does unless name is actually optional (like below), or it is being transformed, but it is not here.
