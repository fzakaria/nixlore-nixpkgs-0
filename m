From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 17:01:39 +0000
Message-ID: <528448.rc3364156347@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3364054517@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3364054517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364156347
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -105,6 +120,14 @@ let
> [...]
>  in
>  {
> +  emacs31 = import ./make-emacs.nix (mkArgs {
> +    pname = "emacs";
> +    version = "31.0.90";
> +    variant = "prerelease";
> +    rev = "emacs-31.0.90";
> +    hash = "sha256-Kptar2/yVZSX41AVYnFiFa3Znbw+Kui7lskwTBEa4Rk=";

I can reproduce this hash:

```console
$ nix-prefetch-url --unpack https://alpha.gnu.org/gnu/emacs/pretest/emacs-31.0.90.tar.xz                                                                                              27
path is '/nix/store/b8qrg7mmz85w17lx1r9lgmivlhf8qnvi-emacs-31.0.90.tar.xz'
06g1388lqc69jsxyhaiypjfxkb8mc9qn45ahwfbr8mgjdypmm6ra
$ nix hash convert --hash-algo sha256 06g1388lqc69jsxyhaiypjfxkb8mc9qn45ahwfbr8mgjdypmm6ra                                                                                            22
sha256-Kptar2/yVZSX41AVYnFiFa3Znbw+Kui7lskwTBEa4Rk=
```
