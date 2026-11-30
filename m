From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Mon, 30 Nov 2026 11:16:18 +0000
Message-ID: <589464.rc4738385022@nixpkgs.nixlore.dev>
In-Reply-To: <589464.patch.982f46debdb8@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.patch.982f46debdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4738385022
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/tests/default.nix b/pkgs/development/python-modules/emerge/tests/default.nix
> @@ -16,45 +18,51 @@ let
> [...]
> +              # pgrep in PATH it crashes with FileNotFoundError. Exit 1 signals Finder is
> +              # not running so it falls back to checking $DISPLAY / offscreen rendering.
> +              (writeShellScriptBin "pgrep" "exit 1")
> +            ];
>  
> -        env.EMERGE_MP_SOLVER = lib.optionalString python.pkgs.emerge.cudaSupport "CUDSS";
> -        env.NUMBA_DISABLE_JIT = 1; # quite slow and won't be cached anyways
> +          env.EMERGE_MP_SOLVER = lib.optionalString python.pkgs.emerge.cudaSupport "CUDSS";

Why remove `env.NUMBA_DISABLE_JIT = 1`?
