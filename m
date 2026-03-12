From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turingdb: init at 1.22
Date: Thu, 12 Mar 2026 15:34:54 +0000
Message-ID: <498707.rc2925532894@nixpkgs.nixlore.dev>
In-Reply-To: <498707.patch.4d2b52ef6dc1@nixpkgs.nixlore.dev>
References: <498707@nixpkgs.nixlore.dev> <498707.patch.4d2b52ef6dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498707#discussion_r2925532894
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [
> +    (lib.cmakeFeature "OpenMP_CXX_FLAGS" "-fopenmp")
> +    (lib.cmakeFeature "OpenMP_CXX_LIB_NAMES" "omp")
> +    (lib.cmakeFeature "OpenMP_omp_LIBRARY" "${lib.getLib llvmPackages_20.openmp}/lib/libomp.dylib")
> +  ];
> +
> +  doCheck = false;

Usually, when the checks are disabled, a comment must be added explaining the reasons.
