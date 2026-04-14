From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Tue, 14 Apr 2026 21:25:48 +0000
Message-ID: <509970.rc3082603819@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3082603819
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,14 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
>  
> +#### `__structuredAttrs` {#var-stdenv-__structuredAttrs}
> +
> +`__structuredAttrs` changes the way derivation attributes are passed to the builder. If set to true, the other derivation attributes are serialised into a file in JSON format, instead of being exported as bash environment variables. This means that environment variables needed for the build process *must* be added to the `env` attribute, otherwise they will not be exported.
> +
> +`__structuredAttrs` is a complete replacement for the way attributes are handled currently, and is the preferred default.
> +
> +See the nix language documentation for more information: [builder-execution](https://nix.dev/manual/nix/2.32/store/building.html#builder-execution), [advanced-attributes](https://nix.dev/manual/nix/2.32/language/advanced-attributes.html#adv-attr-structuredAttrs).

Another section I missed earlier is:
https://nix.dev/manual/nix/2.34/store/derivation/#structured-attrs

Maybe we should format these as a bullet-point list?
