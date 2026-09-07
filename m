From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numba-cuda: init at 0.30.4
Date: Mon, 07 Sep 2026 19:12:12 +0000
Message-ID: <560567.rc3952148103@nixpkgs.nixlore.dev>
In-Reply-To: <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev> <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567#discussion_r3952148103
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +    + ''
> +      substituteInPlace testing/Makefile \
> +        --replace-fail "GPU_CC := " "GPU_CC ?= " \
> +        --replace-fail "NRT_INCLUDE_DIR := " "NRT_INCLUDE_DIR ?= "
> +    ''
> +    # `determine_include_flags()` scrapes `nvcc -v` for a single `INCLUDES=` line and bails out on
> +    # anything else. nixpkgs' nvcc prints two, and neither carries the CUDA runtime headers, which
> +    # are passed through `NIX_CFLAGS_COMPILE` instead.

stale comment?
