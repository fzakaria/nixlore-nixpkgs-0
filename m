From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide access to finalPackage via finalAttrs
Date: Sun, 03 May 2026 17:47:50 +0000
Message-ID: <516099.rc3178517605@nixpkgs.nixlore.dev>
In-Reply-To: <516099.rc3178347200@nixpkgs.nixlore.dev>
References: <516099@nixpkgs.nixlore.dev> <516099.rc3178347200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516099#discussion_r3178517605
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -155,10 +155,14 @@ let
> [...]
> -  buildMavenPackage finalAttrs
> +let
> +  finalPackage =
> +    if !lib.isFunction fnOrAttrs then
> +      buildMavenPackage fnOrAttrs
> +    else
> +      let
> +        finalAttrs = fnOrAttrs (finalAttrs // { inherit finalPackage; });

This works due to the fact that nix is lazy evaluated. As long as you don't access an attribute in an attrSet, nix will not evaluate that attribute. For that reason we can have tricks like `stdenv.mkDerivation(finalAttrs: ...)` where we access finalAttrs to define other attributes (e.g. we often define `src.tag` based on `finalAttrs.version`.

In the case of `finalPackage` this works because when we build `finalPackage`, as long as we do not access `finalPackage` the evaluation will not end up in infinite recursion.

Most of the time we will use `finalPackage` to define a test, e.g.

```nix
passthru.tests.version = testers.version {
	package = finalAttrs.finalPackage;
};
```

In this case when nix evaluates `nix-build -A some-package.tests.version` it will find `finalPackage` when evaluating `package = finalAttrs.finalPackage`, which will cause it to evaluate `finalPackage`, which will cause building the derivation that produces `finalPackage`.

It's difficult to wrap one's head around it, but it works :)

`lib/fixed-points.nix` has more about this.
