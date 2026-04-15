From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 16:37:09 +0000
Message-ID: <509970.rc3087972631@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3087972631
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +This means that attributes intended as environment variables needed for the build process *must* be added to the {option}`env` attribute.
> +
> +::: {.warning}
> +`__structuredAttrs` is a complete replacement for the way attributes are handled currently, and is the preferred default.
> +
> +All new top level packages must enable `__structuredAttrs`.
> +
> +When set to true, other advanced attributes such as {option}`allowedReferences`, {option}`allowedRequisites`, {option}`disallowedReferences` and {option}`disallowedRequisites`, {option}`maxSize`, and {option}`maxClosureSize` will have no effect.

```suggestion
When enabled, other advanced attributes such as `allowedReferences`, `allowedRequisites`, `disallowedReferences` and `disallowedRequisites`, `maxSize`, and `maxClosureSize` will have no effect.
```
`{option}` is for NixOS module options. A quick grep shows it is only used twice in the nixpkgs manual:
```
$ rg '\{option\}'
README.md
127:- `` {option}`networking.useDHCP` ``

release-notes/rl-2505.section.md
270:  If KMonad is used to execute shell commands, hardening may make some of them fail.  In that case, you can disable hardening using the {option}`services.kmonad.keyboards.<name>.enableHardening` option.
```
That said, this is the kinda thing that should be documented upstream IMO, rather than duplicated in both the Nix and Nixpkgs manuals:
```suggestion
```
