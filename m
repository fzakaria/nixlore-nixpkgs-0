From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 16:57:51 +0000
Message-ID: <509970.rc3088079436@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3088079436
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +
> +`__structuredAttrs` changes the way derivation attributes are passed to the builder.
> +
> +If set to true, two files are created, {file}`.attrs.sh` and {file}`.attrs.json`, as well as the environment variables {env}`NIX_ATTRS_SH_FILE` and {env}`NIX_ATTRS_JSON_FILE`, which point to the exact location of their respective file, both in a build, and in a {command}`nix-shell`.
> +
> +{file}`.attrs.json` contains the (other) derivation attributes serialised into JSON format.
> +
> +{file}`.attrs.sh` contains all parameters that are at most one level deep, with Nix lists being converted to Bash arrays and Nix attribute sets to Bash associative arrays.



I'm not sure about naming `.attrs.sh` instead of `NIX_ATTRS_SH_FILE`. It feels like leaking an implementation detail. That said "`NIX_ATTRS_SH_FILE` contains ..." would be wrong, because the env var doesn't contain anything other than a filepath; the file it references does. We could do something like "The `NIX_ATTRS_SH_FILE` file contains..."?

Otherwise, I tried to tighten the wording a little:

```suggestion
The {env}`NIX_ATTRS_SH_FILE` file contains top-level derivation attributes that can be represented as Bash shell variables.
For example, flat lists and attribute sets are represented as Bash arrays and associative arrays, respectively.
```
