From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.hoomd-blue: 6.0.0 -> 7.2.1; python3Packages.hoomd-blue: add debtquity as maintainer; python3Packages.gsd: 4.2.0 -> 5.0.1; python3Packages.gsd: add debtquity as maintainer
Date: Tue, 27 Oct 2026 14:09:35 +0000
Message-ID: <579046.rc4389685374@nixpkgs.nixlore.dev>
In-Reply-To: <579046.patch.33667443e034@nixpkgs.nixlore.dev>
References: <579046@nixpkgs.nixlore.dev> <579046.patch.33667443e034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579046#discussion_r4389685374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
> @@ -1,70 +1,100 @@
> [...]
> +    [ (lib.cmakeBool "BUILD_METAL" withMetal) ]
> +    [ (lib.cmakeBool "BUILD_MPCD" withMpcd) ]
> +
> +    [ (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck) ]
> +
> +    [ (lib.cmakeBool "ENABLE_MPI" withMpi) ]
> +    (lib.optional withMpi (lib.cmakeFeature "MPI_HOME" "${lib.getDev mpi}"))
> +  ];

This should be one list and not be concatinated
