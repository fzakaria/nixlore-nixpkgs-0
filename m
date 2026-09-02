From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trilinos: 16.1.0 -> 17.2.0
Date: Wed, 02 Sep 2026 21:07:34 +0000
Message-ID: <556077.c5516414712@nixpkgs.nixlore.dev>
In-Reply-To: <556077@nixpkgs.nixlore.dev>
References: <556077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556077#issuecomment-5516414712
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fedeinthemix

Sorry I should’ve mentioned that it’s not ready for review. I got really
busy with life and haven’t had time to make a fix

On Wed, Sep 2, 2026 at 12:55 PM fedeinthemix ***@***.***>
wrote:

> *fedeinthemix* left a comment (NixOS/nixpkgs#556077)
> <https://github.com/NixOS/nixpkgs/pull/556077#issuecomment-5515515374>
> nixpkgs-review result
>
> Generated using nixpkgs-review <https://github.com/Mic92/nixpkgs-review>.
>
> Command: nixpkgs-review pr 556077
> Commit: 0c1dd8122f806e213f8214f4721354581cbecd5f
> ------------------------------
> x86_64-linux ❌ 5 packages failed to build:
>
>    - trilinos
>    - trilinos-mpi
>    - trilinos_16-mpi
>    - xyce
>    - xyce-parallel
>
> ✅ 1 package built:
>
>    - trilinos_16
>
> ------------------------------
> Error logs: `x86_64-linux` trilinos
>
> TPL 'gtest' is to simply disable it with:
>   -DTPL_ENABLE_gtest=OFF
> which will disable it and will recursively disable all of the
> downstream packages that have required dependencies on it, including
> the package 'ShyLU_NodeTacho' which triggered its enable.
> When you reconfigure, just grep the cmake stdout for 'gtest'
> and then follow the disables that occur as a result to see what impact
> this TPL disable has on the configuration of Trilinos.
>
> CMake Error at cmake/tribits/core/package_arch/TribitsProcessEnabledTpls.cmake:248 (message):
>
> ERROR: TPL_gtest_NOT_FOUND=TRUE, aborting!
>
> Call Stack (most recent call first):
>
> cmake/tribits/core/package_arch/TribitsProcessEnabledTpls.cmake:141 (tribits_address_failed_tpl_find)
>
> cmake/tribits/core/package_arch/TribitsProcessEnabledTpls.cmake:75 (tribits_process_enabled_standard_tpl)
>
> cmake/tribits/core/package_arch/TribitsProjectImpl.cmake:169 (tribits_process_enabled_tpls)
>
> cmake/tribits/core/package_arch/TribitsProject.cmake:62 (tribits_project_impl)
>
> CMakeLists.txt:48 (TRIBITS_PROJECT)
>
> -- Configuring incomplete, errors occurred!
>
> trilinos-mpi
>
> -- Leaving current CMAKE_Fortran_COMPILER=mpif77 since it is already set!
> -- MPI_EXEC='MPI_EXEC-NOTFOUND'
> -- The C compiler identification is unknown
> CMake Error at cmake/tribits/core/package_arch/TribitsGlobalMacros.cmake:1432 (enable_language):
>   The CMAKE_C_COMPILER:
>
> mpicc
>
> is not a full path and was not found in the PATH.
>
> Tell CMake where to find the compiler by setting either the environment
> variable "CC" or the CMake cache entry CMAKE_C_COMPILER to the full path to
> the compiler, or to the compiler name if it is in the PATH.
> Call Stack (most recent call first):
> cmake/tribits/core/package_arch/TribitsProjectImpl.cmake:159
> (tribits_setup_env)
> cmake/tribits/core/package_arch/TribitsProject.cmake:62
> (tribits_project_impl)
> CMakeLists.txt:48 (TRIBITS_PROJECT)
>
> -- Configuring incomplete, errors occurred!
>
> trilinos_16-mpi
>
> -- Leaving current CMAKE_Fortran_COMPILER=mpif77 since it is already set!
> -- MPI_EXEC='MPI_EXEC-NOTFOUND'
> -- The C compiler identification is unknown
> CMake Error at cmake/tribits/core/package_arch/TribitsGlobalMacros.cmake:1432 (enable_language):
>   The CMAKE_C_COMPILER:
>
> mpicc
>
> is not a full path and was not found in the PATH.
>
> Tell CMake where to find the compiler by setting either the environment
> variable "CC" or the CMake cache entry CMAKE_C_COMPILER to the full path to
> the compiler, or to the compiler name if it is in the PATH.
> Call Stack (most recent call first):
> cmake/tribits/core/package_arch/TribitsProjectImpl.cmake:159
> (tribits_setup_env)
> cmake/tribits/core/package_arch/TribitsProject.cmake:62
> (tribits_project_impl)
> CMakeLists.txt:53 (TRIBITS_PROJECT)
>
> -- Configuring incomplete, errors occurred!
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/556077?email_source=notifications&email_token=A3QHV6OWXPOBKNXDXFQE5UT5NB3KLA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKNJRGU2TCNJTG42KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-5515515374>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6L2R6CW3YL5FJHLI3D5NB3KLAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GUZDGNJUHA3DONRUUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/A3QHV6IIHPWJDJZI3ELWF4T5NB3KLA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKNJRGU2TCNJTG42KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KUZTPN52GK4S7NFXXG>
> and Android
> <https://github.com/notifications/mobile/android/A3QHV6OXHHEDEQFM6TUMUQ35NB3KLA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKNJRGU2TCNJTG42KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA>.
> Download it today!
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
