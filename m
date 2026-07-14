From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Tue, 14 Jul 2026 20:56:51 +0000
Message-ID: <541934.rc3582569676@nixpkgs.nixlore.dev>
In-Reply-To: <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3582569676
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust-benchmark-tools/package.nix b/pkgs/by-name/fa/faust-benchmark-tools/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +        substituteInPlace $s \
> +          --replace-fail '#!/bin/bash' '#!${runtimeShell}'
> +      done
> +    ''
> +    # `llvm-config` is invoked at runtime by faust2object; on cross builds
> +    # nixpkgs ships it as `llvm-config-native`. Mirrors the patch applied
> +    # in the main faust package.
> +    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''

`!stdenv.buildPlatform.canExecute stdenv.hostPlatform` is the better condition
