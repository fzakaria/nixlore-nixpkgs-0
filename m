From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 26 May 2026 18:34:25 +0000
Message-ID: <524473.rc3306027603@nixpkgs.nixlore.dev>
In-Reply-To: <524473.patch.060236fbb043@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev> <524473.patch.060236fbb043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#discussion_r3306027603
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}'
> +    substituteInPlace internal/apply/apply_test.go \
> +      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}' \
> +      --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}' \
> +      --replace-fail '#!/bin/sh' '#!${lib.getExe bash}'
> +  '';
> +
> +  buildPhase = ''

buildGoModule already provides a buildPhase.

See other examples, they don't have a buildPhase:
* [deja](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/de/deja/package.nix)
* [sbb-tui](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sb/sbb-tui/package.nix)
