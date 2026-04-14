From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Tue, 14 Apr 2026 14:57:35 +0000
Message-ID: <509970.rc3080405954@nixpkgs.nixlore.dev>
In-Reply-To: <509970.rc3080025613@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.rc3080025613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3080405954
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,11 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
>  
>  Unless set to `false`, some build systems with good support for parallel building including `cmake`, `meson`, and `qmake` will set it to `true`.
>  
> +#### `__structuredAttrs` {#var-stdenv-__structuredAttrs}
> +
> +`__structuredAttrs` changes the way derivation attributes are passed to the builder. If set to true, attributes are passed as proper bash data types, not unstructured strings.
> +This means that builders can reason better about the types of attributes, and don't have to resort to the default string parsing.

He means for example lets say you have an env called `NIXOS_TEST` (don't mind the naming, not important), in normal derivations normally you would declare them like this:
```nix
stdenv.mkDerviation {
#....
NIXOS_TEST = true;
#...
}
```

But with `__structuredAttrs` you have to do to parse as `env` which means environment viable and declare them like this:
```nix
stdenv.mkDerviation {
#....
env.NIXOS_TEST = true;
#...
}
```
or 
```nix
stdenv.mkDerviation {
#....
# This is for multiple envs.
env = {
	NIXOS_TEST = true; 
	#...
};
#...
}
```
