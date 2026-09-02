From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trilinos: 16.1.0 -> 17.2.0
Date: Wed, 02 Sep 2026 19:54:55 +0000
Message-ID: <556077.c5515515374@nixpkgs.nixlore.dev>
In-Reply-To: <556077@nixpkgs.nixlore.dev>
References: <556077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556077#issuecomment-5515515374
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556077`
Commit: `0c1dd8122f806e213f8214f4721354581cbecd5f`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- trilinos
- trilinos-mpi
- trilinos_16-mpi
- xyce
- xyce-parallel

  :white_check_mark: 1 package built:

- trilinos_16

---

Error logs: `x86_64-linux`

trilinos
<pre>TPL &#x27;gtest&#x27; is to simply disable it with:
  -DTPL_ENABLE_gtest=OFF
which will disable it and will recursively disable all of the
downstream packages that have required dependencies on it, including
the package &#x27;ShyLU_NodeTacho&#x27; which triggered its enable.
When you reconfigure, just grep the cmake stdout for &#x27;gtest&#x27;
and then follow the disables that occur as a result to see what impact
this TPL disable has on the configuration of Trilinos.

CMake Error at cmake/tribits/core/package_arch/TribitsProcessEnabledTpls.cmake:248 (message):
  ERROR: TPL_gtest_NOT_FOUND=TRUE, aborting!
Call Stack (most recent call first):
  cmake/tribits/core/package_arch/TribitsProcessEnabledTpls.cmake:141 (tribits_address_failed_tpl_find)
  cmake/tribits/core/package_arch/TribitsProcessEnabledTpls.cmake:75 (tribits_process_enabled_standard_tpl)
  cmake/tribits/core/package_arch/TribitsProjectImpl.cmake:169 (tribits_process_enabled_tpls)
  cmake/tribits/core/package_arch/TribitsProject.cmake:62 (tribits_project_impl)
  CMakeLists.txt:48 (TRIBITS_PROJECT)

-- Configuring incomplete, errors occurred!</pre>

trilinos-mpi
<pre>-- Leaving current CMAKE_Fortran_COMPILER=mpif77 since it is already set!
-- MPI_EXEC=&#x27;MPI_EXEC-NOTFOUND&#x27;
-- The C compiler identification is unknown
CMake Error at cmake/tribits/core/package_arch/TribitsGlobalMacros.cmake:1432 (enable_language):
  The CMAKE_C_COMPILER:

    mpicc

  is not a full path and was not found in the PATH.

  Tell CMake where to find the compiler by setting either the environment
  variable &quot;CC&quot; or the CMake cache entry CMAKE_C_COMPILER to the full path to
  the compiler, or to the compiler name if it is in the PATH.
Call Stack (most recent call first):
  cmake/tribits/core/package_arch/TribitsProjectImpl.cmake:159 (tribits_setup_env)
  cmake/tribits/core/package_arch/TribitsProject.cmake:62 (tribits_project_impl)
  CMakeLists.txt:48 (TRIBITS_PROJECT)

-- Configuring incomplete, errors occurred!</pre>

trilinos_16-mpi
<pre>-- Leaving current CMAKE_Fortran_COMPILER=mpif77 since it is already set!
-- MPI_EXEC=&#x27;MPI_EXEC-NOTFOUND&#x27;
-- The C compiler identification is unknown
CMake Error at cmake/tribits/core/package_arch/TribitsGlobalMacros.cmake:1432 (enable_language):
  The CMAKE_C_COMPILER:

    mpicc

  is not a full path and was not found in the PATH.

  Tell CMake where to find the compiler by setting either the environment
  variable &quot;CC&quot; or the CMake cache entry CMAKE_C_COMPILER to the full path to
  the compiler, or to the compiler name if it is in the PATH.
Call Stack (most recent call first):
  cmake/tribits/core/package_arch/TribitsProjectImpl.cmake:159 (tribits_setup_env)
  cmake/tribits/core/package_arch/TribitsProject.cmake:62 (tribits_project_impl)
  CMakeLists.txt:53 (TRIBITS_PROJECT)

-- Configuring incomplete, errors occurred!</pre>
