From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.hoomd-blue: 6.0.0 -> 7.2.1; python3Packages.hoomd-blue: add debtquity as maintainer; python3Packages.gsd: 4.2.0 -> 5.0.1; python3Packages.gsd: add debtquity as maintainer
Date: Tue, 27 Oct 2026 17:13:58 +0000
Message-ID: <579046.rc4391829885@nixpkgs.nixlore.dev>
In-Reply-To: <579046.rc4389685374@nixpkgs.nixlore.dev>
References: <579046@nixpkgs.nixlore.dev> <579046.rc4389685374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579046#discussion_r4391829885
X-GitHub-Login: debtquity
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

changing to:

```
  cmakeFlags = [
    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/${python.sitePackages}")

    (lib.cmakeBool "BUILD_MD" withMd)
    (lib.cmakeBool "BUILD_HPMC" withHpmc)
    (lib.cmakeBool "BUILD_METAL" withMetal)
    (lib.cmakeBool "BUILD_MPCD" withMpcd)

    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)

    (lib.cmakeBool "ENABLE_MPI" withMpi)
    (lib.optional withMpi (lib.cmakeFeature "MPI_HOME" "${lib.getDev mpi}"))
  ];
```

causes `CMAKE_INSTALL_PREFIX` to not propagate to build, and system tries to install directly in nix store:

```
-- Install configuration: "Release"
CMake Error at hoomd/extern/cmake_install.cmake:41 (file):
  file cannot create directory:
  /nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/site-packages/hoomd/include/hoomd/extern.
  Maybe need administrative privileges.
Call Stack (most recent call first):
  hoomd/cmake_install.cmake:42 (include)
  cmake_install.cmake:47 (include)


make: *** [Makefile:110: install] Error 1
```
