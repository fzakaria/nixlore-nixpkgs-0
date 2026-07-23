From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libr3: migrate to pcre2 and modernize
Date: Thu, 23 Jul 2026 12:41:02 +0000
Message-ID: <526145.rc3638137176@nixpkgs.nixlore.dev>
In-Reply-To: <526145.patch.390fa4c07b19@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev> <526145.patch.390fa4c07b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145#discussion_r3638137176
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
> @@ -2,37 +2,45 @@
> [...]
>      pkg-config
>    ];
>  
> -  buildInputs = [ check ];
> -  propagatedBuildInputs = [ pcre ];
> +  buildInputs = [
> +    check
> +    pcre2

This actually needs to be propagated. Reason being their header:

`cat ${libr3}/include/r3/r3.h`
```c
/*
 * r3.h
 * Copyright (C) 2014 c9s <yoanlin93@gmail.com>
 *
 * Distributed under terms of the MIT license.
 */
#ifndef R3_NODE_H
#define R3_NODE_H

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define PCRE2_CODE_UNIT_WIDTH 8
#include <pcre2.h>

...
```
No downstream package can use that header without also having `pcre2` available. This is what `propagatedBuildInputs` is for.
```suggestion
  ];

  propagatedBuildInputs = [
    pcre2
```
