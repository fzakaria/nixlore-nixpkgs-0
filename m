From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Tue, 14 Apr 2026 21:24:33 +0000
Message-ID: <509970.rc3082598299@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3082598299
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,14 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
>  
>  Unless set to `false`, some build systems with good support for parallel building including `cmake`, `meson`, and `qmake` will set it to `true`.
>  
> +#### `__structuredAttrs` {#var-stdenv-__structuredAttrs}
> +
> +`__structuredAttrs` changes the way derivation attributes are passed to the builder. If set to true, the other derivation attributes are serialised into a file in JSON format, instead of being exported as bash environment variables. This means that environment variables needed for the build process *must* be added to the `env` attribute, otherwise they will not be exported.

The bit about environment variables is true, but misleading. It wrongly implies that you should migrate all your "input attrs" into `env`.

`__structuredAttrs` does not just produce the JSON file, it also creates structured bash variables (when possible). E.g. it creates bash arrays for nix lists, or associative arrays for simple attrsets.

That is implemented by `NIX_ATTRS_SH_FILE`, which most builders source early in the build.

It does not create "exported" environment variables, as bash doesn't support "structured" variables being exported (oversimplifying). So yes, if you really need an _exported_ environment variable, `env.foo` is correct; otherwise `foo` is best.

It'd also be good to refer to the JSON file by name, `NIX_ATTRS_JSON_FILE`, as this hints at how people can use it.
