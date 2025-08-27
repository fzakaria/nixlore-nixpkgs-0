From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-top: fix build with gettext 0.25
Date: Wed, 27 Aug 2025 12:21:53 +0000
Message-ID: <437463.rc2303763915@nixpkgs.nixlore.dev>
In-Reply-To: <437463.patch.a86f5c0580a3@nixpkgs.nixlore.dev>
References: <437463@nixpkgs.nixlore.dev> <437463.patch.a86f5c0580a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437463#discussion_r2303763915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-top/default.nix b/pkgs/applications/virtualization/virt-top/default.nix
> @@ -40,8 +41,9 @@ stdenv.mkDerivation rec {
>      ++ [ libxml2 ];
>  
>    prePatch = ''
> -    substituteInPlace ocaml-dep.sh.in --replace '#!/bin/bash' '#!${stdenv.shell}'
> -    substituteInPlace ocaml-link.sh.in --replace '#!/bin/bash' '#!${stdenv.shell}'
> +    substituteInPlace ocaml-dep.sh.in --replace-warn '#!/bin/bash' '#!${stdenv.shell}'
> +    substituteInPlace ocaml-link.sh.in --replace-warn '#!/bin/bash' '#!${stdenv.shell}'
> +    substituteInPlace configure.ac --replace-warn 'AC_CONFIG_MACRO_DIR([m4])' 'AC_CONFIG_MACRO_DIRS([m4 ${gettext}/share/gettext/m4])'

```suggestion
    substituteInPlace ocaml-dep.sh.in --replace-fail'#!/bin/bash' '#!${stdenv.shell}'
    substituteInPlace ocaml-link.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
    substituteInPlace configure.ac --replace-fail 'AC_CONFIG_MACRO_DIR([m4])' 'AC_CONFIG_MACRO_DIRS([m4 ${gettext}/share/gettext/m4])'
```
