From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 12:25:53 +0000
Message-ID: <495715.rc2877967850@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.4c5ed2cb103c@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.4c5ed2cb103c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877967850
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linja-pi-pu-lukin/package.nix b/pkgs/by-name/li/linja-pi-pu-lukin/package.nix
> @@ -1,27 +1,23 @@
>  {
> +  fetchzip,
> +  installFonts,
>    lib,
>    stdenvNoCC,
> -  fetchurl,

To make things even easier for this attribute's commits, I'd separate the changes of it to several different commits:

```
..>: add `0-` prefix to `unstable-` version
..>: use installFonts with `fetchFromGitHub` (instead of web.archive)
..>: 0-unstable-{2021-10-29 -> 2022-04-03}
```

This way you emphasize:

- `0-` prefix is required per pkgs/README.md instructions
- using `fetchFromGitHub` is better then `web.archive`, and this can be done no matter what is the Git revision.

The `fetchurl` argument should be replaced by the `fetchFromGitHub` argument, without changing the order of arguments. I'd also put `installFonts` below it.
