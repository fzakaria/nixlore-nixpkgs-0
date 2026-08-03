From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 07:51:19 +0000
Message-ID: <546633.rc3702173288@nixpkgs.nixlore.dev>
In-Reply-To: <546633.rc3702153532@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.rc3702153532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702173288
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/tests/default.nix b/pkgs/development/python-modules/emerge/tests/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      mesa.llvmpipeHook # OpenGL context
> +    ];
> +
> +    env.EMERGE_MP_SOLVER = lib.optionalString python.pkgs.emerge.cudaSupport "CUDSS";
> +    env.NUMBA_DISABLE_JIT = 1; # quite slow and won't be cached anyways
> +  }
> +  ''
> +    for file in ${./001-first-simulation.py}; do

I was going to say. The `passthru.tests` attribute also points directly to the 001-first-simulation test. Maybe would be better if it's split into `passthru.tests.first-simulation` and `passthru.tests.resonant-cavity`
