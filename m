From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uzdoom: 4.14.3 -> 5.0.0, modernize
Date: Sat, 29 Aug 2026 01:28:29 +0000
Message-ID: <557571.c5459496610@nixpkgs.nixlore.dev>
In-Reply-To: <557571@nixpkgs.nixlore.dev>
References: <557571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557571#issuecomment-5459496610
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Resolved. CI helped diagnose this: https://github.com/UZDoom/UZDoom/actions/runs/33217023096/job/99002926166#step:12:385

```
 error: Cannot build '/nix/store/z50yx4iwp0hm9p1pwckj92v1n0bi83hz-uzdoom-5.0.0.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/kl319z4d49y8c015wspksbqz05dcj976-uzdoom-5.0.0
         Last 25 log lines:
         > : && /nix/store/pwml4akrsnl3ismgd778y5cc117zskk2-cmake-4.3.4/bin/cmake -E rm -f libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND" libfoo.a && /nix/store/pwml4akrsnl3ismgd778y5cc117zskk2-cmake-4.3.4/bin/cmake -E touch libfoo.a && :
         > sh: line 1: CMAKE_CXX_COMPILER_AR-NOTFOUND: command not found
         > ninja: build stopped: subcommand failed.
         >
         >
         > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
         > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
         > -- Found Threads: TRUE
         > -- Found Python3: /nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/bin/python3.14 (found suitable version "3.14.7", minimum required is "3.6") found components: Interpreter
         > -- Found BZip2: /nix/store/fk8dbxjdnizkhklczkqdh9m9by94ab7k-bzip2-1.0.8/lib/libbz2.dylib (found version "1.0.8")
         > -- Looking for BZ2_bzCompressInit
         > -- Looking for BZ2_bzCompressInit - found
         > -- Found VPX: /nix/store/197f6rmxa78hi1n3wffypafpp7vppjzm-libvpx-1.16.0/lib/libvpx.a
         > -- Looking for fts_set
         > -- Looking for fts_set - found
         > CMake Error at /nix/store/pwml4akrsnl3ismgd778y5cc117zskk2-cmake-4.3.4/share/cmake-4.3/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
         >   Could NOT find Vulkan (missing: Vulkan_INCLUDE_DIR MoltenVK) (found version
         >   "")
         > Call Stack (most recent call first):
         >   /nix/store/pwml4akrsnl3ismgd778y5cc117zskk2-cmake-4.3.4/share/cmake-4.3/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
         >   /nix/store/pwml4akrsnl3ismgd778y5cc117zskk2-cmake-4.3.4/share/cmake-4.3/Modules/FindVulkan.cmake:710 (find_package_handle_standard_args)
         >   libraries/ZVulkan/CMakeLists.txt:198 (find_package)
         >
         > 
         > -- Configuring incomplete, errors occurred!
         For full logs, run:
           nix log /nix/store/z50yx4iwp0hm9p1pwckj92v1n0bi83hz-uzdoom-5.0.0.drv
  error: Cannot build '/nix/store/ygprj7qm6ws0p9gjafzq29xsd9rl471f-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/crhb5x52d0wpvwgdj67jii84xsc2n0sh-review-shell
  1 package failed to build:
  uzdoom
```
