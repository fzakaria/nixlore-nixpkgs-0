From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Tue, 14 Jul 2026 20:55:35 +0000
Message-ID: <541934.rc3582562409@nixpkgs.nixlore.dev>
In-Reply-To: <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3582562409
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust-benchmark-tools/package.nix b/pkgs/by-name/fa/faust-benchmark-tools/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    # patchShebangs (both auto and explicit) silently skips these on this
> +    # derivation — suspected interaction with __structuredAttrs. Rewrite
> +    # the shebangs in-source so the installed and wrapped versions have a
> +    # working interpreter.
> +    ''
> +      for s in faustbench faust2object faust-tester; do
> +        substituteInPlace $s \
> +          --replace-fail '#!/bin/bash' '#!${runtimeShell}'

`patchShebangs --host` may be a better idea (and both that and `substituteInPlace`) takes multiple file names as positional arguments, so you don't need that for loop.
