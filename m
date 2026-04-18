From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Sat, 18 Apr 2026 00:52:52 +0000
Message-ID: <504293.rc3104148504@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3040846663@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3040846663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3104148504
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -199,6 +238,10 @@ stdenv.mkDerivation (finalAttrs: {
>      touch _build/default/lib/.built
>    '';
>  
> +  preBuild = lib.optionalString npmToolingUsed /* sh */ ''

I would prefer removing the little comment. What are you trying to achieve? Syntax highlighting? It's not a common practice in nixpkgs:

```shellsession
[chuang@hawthorn:~/code/nixpkgs]$ grep -r '/\* sh \*/'

[chuang@hawthorn:~/code/nixpkgs]$ grep -r '/\* bash \*/'

```
