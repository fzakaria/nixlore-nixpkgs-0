From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 16:19:41 +0000
Message-ID: <509970.rc3087875839@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3087875839
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
>  
>  Unless set to `false`, some build systems with good support for parallel building including `cmake`, `meson`, and `qmake` will set it to `true`.
>  
> +#### `__structuredAttrs` {#var-stdenv-__structuredAttrs}
> +
> +`__structuredAttrs` changes the way derivation attributes are passed to the builder.
> +
> +If set to true, two files are created, {file}`.attrs.sh` and {file}`.attrs.json`, as well as the environment variables {env}`NIX_ATTRS_SH_FILE` and {env}`NIX_ATTRS_JSON_FILE`, which point to the exact location of their respective file, both in a build, and in a {command}`nix-shell`.

I tried breaking this up into three sentences:

```suggestion
If enabled, two files are created, {file}`.attrs.sh` and {file}`.attrs.json`.
Corresponding environment variables, {env}`NIX_ATTRS_SH_FILE` and {env}`NIX_ATTRS_JSON_FILE`, point to the exact location of their respective file.
The exact locations are especially useful in a {command}`nix-shell`.
```

But I think this is too much detail; I'm not convinced we need to mention the actual filenames, since we should typically use their environment variables. If we don't mention the file names, then we don't need to imply that the env variables are needed in `nix-shell`.

An alternative wording might be something like:

```suggestion
If enabled, a shell script and a JSON representation of the derivation attributes are created.
The environment variables {env}`NIX_ATTRS_SH_FILE` and {env}`NIX_ATTRS_JSON_FILE` point to the exact location of these files.
```
