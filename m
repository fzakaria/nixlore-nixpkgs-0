From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 16:52:03 +0000
Message-ID: <509970.rc3088047554@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3088047554
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +If set to true, two files are created, {file}`.attrs.sh` and {file}`.attrs.json`, as well as the environment variables {env}`NIX_ATTRS_SH_FILE` and {env}`NIX_ATTRS_JSON_FILE`, which point to the exact location of their respective file, both in a build, and in a {command}`nix-shell`.
> +
> +{file}`.attrs.json` contains the (other) derivation attributes serialised into JSON format.
> +
> +{file}`.attrs.sh` contains all parameters that are at most one level deep, with Nix lists being converted to Bash arrays and Nix attribute sets to Bash associative arrays.
> +
> +This means that attributes intended as environment variables needed for the build process *must* be added to the {option}`env` attribute.
> +

Another thing that may be worth calling out (alongside `env`) is `passAsFile`.

One of structured attrs benefits is that we no longer _need_ `passAsFile` to workaround shell argument length limits:

> This obviates the need for [`passAsFile`](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-passAsFile) since JSON files have no size restrictions, unlike process environments.

However, nix (or stdenv?) goes a step further and disables `passAsFile` when `__structuredAttrs` is enabled. At least, if I recall correctly.

If you need to pass large text or json data into a derivation, the "structured attrs way" is to use a tool like `jq` or a JSON-aware buildscript language (instead of bash) to extract the relevant JSON.

E.g. 

```nix
# This replaces `passAsFile = [ "foo" "bar" ]`
stdenv.mkDerivation {

  __structuredAttrs = true;

  foo = { /* some big and complex attrset */ };
  bar = "a reallly long string";

  nativeBuildInputs = [ jq ];

  postUnpack = ''
    jq .foo "$NIX_ATTRS_JSON_FILE" > foo.json
    jq .bar "$NIX_ATTRS_JSON_FILE" --raw-output > bar.txt

  '';
  /* src, name, etc omitted */
}
```
