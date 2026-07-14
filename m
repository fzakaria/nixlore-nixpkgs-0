From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Tue, 14 Jul 2026 22:56:35 +0000
Message-ID: <541934.rc3583185009@nixpkgs.nixlore.dev>
In-Reply-To: <541934.rc3582562409@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.rc3582562409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3583185009
X-GitHub-Login: magnetophon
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

``--host`` no-ops under ``strictDeps`` since there's no host bash in scope; using ``--build`` since this package is native-only anyway.
