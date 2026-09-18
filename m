From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvm: unbreak flang flags and add GPU OpenMP offloading
Date: Fri, 18 Sep 2026 08:49:05 +0000
Message-ID: <564489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564489
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to enable GPU offloading https://clang.llvm.org/docs/OffloadingDesign.html for the LLVM compilers. *Please be gentle with me, touching compilers in nixpkgs is new for me.*

This PR does two things. First, it fixes the broken FLang compiler, which simply got the same wrapper arguments as CLang.  Specifically, the `-mtls-dialect` is not valid for Fortran/FLang and must not be passed to the compiler. I've removed that with a conditional in `add-clang-cc-cflags-before.sh`, although I have to admit, that I'm not sure whether this is the correct place. But I haven't found a better one and it works, i.e. unbreaks FLang in nixpkgs.

Second, it adds the LLVM-OpenMP offloading library and enables passing `rocmSupport` and `cudaSupport` to the LLVM compilers. The compilers are then wrapped to use the OpenMP offloading library, if RoCM or CUDA are enabled.

This enables to compile standard parallel OpenMP code not only to run multithreaded on CPUs, but also on GPUs. For HPC, this is an emerging paradigm, as it allows to utilise standard parallelism features instead of ecosystem specific tooling like RoCM, CUDA or oneAPI.

One popular example would be quantum espresso in nixpkgs, that uses OpenMP GPU offloading, which we should be able to use with these compiler versions.

For example offloading compilers:
```bash
nix shell --impure --expr 'let pkgs = import (fetchTarball "https://github.com/sheepforce/nixpkgs/archive/llvm-offloading.tar.gz") {}; llvm = pkgs.llvmPackages_21.override { rocmSupport = true; }; in [ llvm.clang llvm.flang ]'
```
Example Programs, tested with offloading to my Radeon 7900 XTX:

Fortran with OpenMP offloading
```bash
flang -fopenmp -fopenmp-targets=amdgcn-amd-amdhsa --offload-arch=gfx1101 \
  gol_gpu.f90 -lomp -lomptarget -o gol_gpu
```
```fortran
program game_of_life_gpu
  implicit none
  integer, parameter :: N = 32
  integer :: grid(N, N), next_grid(N, N)
  integer :: i, j, gen, neighbors
  logical :: changed

  ! Glider pattern
  grid = 0
  grid(2,3) = 1
  grid(3,4) = 1
  grid(4,2) = 1
  grid(4,3) = 1
  grid(4,4) = 1

  print "(A)", "Initial (glider at top-left):"
  call print_grid(grid)

  do gen = 1, 16
    !$omp target teams distribute parallel do collapse(2) map(to: grid) map(from: next_grid)
    do j = 1, N
      do i = 1, N
        neighbors = grid(mod(i-2+N, N)+1, mod(j-2+N, N)+1) &
                  + grid(mod(i-2+N, N)+1, j) &
                  + grid(mod(i-2+N, N)+1, mod(j, N)+1) &
                  + grid(i, mod(j-2+N, N)+1) &
                  + grid(i, mod(j, N)+1) &
                  + grid(mod(i, N)+1, mod(j-2+N, N)+1) &
                  + grid(mod(i, N)+1, j) &
                  + grid(mod(i, N)+1, mod(j, N)+1)

        if (grid(i, j) == 1) then
          if (neighbors == 2 .or. neighbors == 3) then
            next_grid(i, j) = 1
          else
            next_grid(i, j) = 0
          end if
        else
          if (neighbors == 3) then
            next_grid(i, j) = 1
          else
            next_grid(i, j) = 0
          end if
        end if
      end do
    end do
    !$omp end target teams distribute parallel do

    grid = next_grid
  end do

  print "(A,I0,A)", "After ", gen-1, " generations:"
  call print_grid(grid)

contains

  subroutine print_grid(g)
    integer, intent(in) :: g(:,:)
    integer :: i
    do i = 1, size(g, 1)
      print "(*(A1))", merge("#", ".", g(i,:) == 1)
    end do
  end subroutine

end program
```
C with OpenMP offloading
```bash
clang -fopenmp -fopenmp-targets=amdgcn-amd-amdhsa --offload-arch=gfx1101 \
  gol_gpu.c -lomp -lomptarget -o gol_gpu
```
```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define N 32

static int count_neighbors(int grid[N][N], int i, int j) {
    int count = 0;
    for (int di = -1; di <= 1; di++) {
        for (int dj = -1; dj <= 1; dj++) {
            if (di == 0 && dj == 0) continue;
            int ni = (i + di + N) % N;
            int nj = (j + dj + N) % N;
            count += grid[ni][nj];
        }
    }
    return count;
}

static void print_grid(int grid[N][N]) {
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            putchar(grid[i][j] ? '#' : '.');
            putchar(' ');
        }
        putchar('\n');
    }
}

int main(void) {
    int grid[N][N], next[N][N];
    memset(grid, 0, sizeof(grid));

    /* Glider */
    grid[1][2] = 1;
    grid[2][3] = 1;
    grid[3][1] = 1;
    grid[3][2] = 1;
    grid[3][3] = 1;

    printf("Initial (glider at top-left):\n");
    print_grid(grid);

    for (int gen = 0; gen < 16; gen++) {
        #pragma omp target teams distribute parallel for collapse(2) \
            map(to: grid) map(from: next)
        for (int i = 0; i < N; i++) {
            for (int j = 0; j < N; j++) {
                int n = count_neighbors(grid, i, j);
                if (grid[i][j]) {
                    next[i][j] = (n == 2 || n == 3) ? 1 : 0;
                } else {
                    next[i][j] = (n == 3) ? 1 : 0;
                }
            }
        }
        memcpy(grid, next, sizeof(grid));
    }

    printf("\nAfter 16 generations:\n");
    print_grid(grid);

    return 0;
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564489
base-commit: 4e5a40b2ca4ccb6ab0a60103458313d76af03c98
