From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scotch: 7.0.12 -> 7.0.18
Date: Thu, 20 Aug 2026 02:25:10 +0000
Message-ID: <550863.c5350434764@nixpkgs.nixlore.dev>
In-Reply-To: <550863@nixpkgs.nixlore.dev>
References: <550863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550863#issuecomment-5350434764
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Request changes: SCOTCH 7.0.13 contains two manually confirmed upstream regressions. Please mark this PR as draft until they are fixed.

## 1. `SCOTCH_archCmpltw()` frees caller-owned memory

Minimal reproducer:
```c
#include <stdint.h>
#include <stdio.h>
#include <scotch.h>

int main(void)
{
    static const SCOTCH_Num weights[] = {1, 0, 3};
    SCOTCH_Arch arch;

    SCOTCH_archInit(&arch);
    int rc = SCOTCH_archCmpltw(&arch, 3, weights);

    printf("expected return=1, got=%d\n", rc);
    return rc == 1 ? 0 : 1;
}
```
Compile and run:
```console
$ cc repro-invalid-weight.c -lscotch -lscotcherr -o repro-invalid-weight
$ ./repro-invalid-weight
```
With SCOTCH 7.0.12, the invalid input is correctly rejected:
```text
ERROR: archCmpltwArchBuild: invalid parameters (2)
expected return=1, got=1
```
With SCOTCH 7.0.13 from this PR:
```text
ERROR: archCmpltwArchBuild2: invalid parameters (2)
free(): invalid pointer
abort (core dumped)
```
In `archCmpltwArchBuild2()`, the invalid-weight path calls:
```c
memFree(velotab);
```
However, `velotab` is the caller-provided `const` array. The function should free its internally allocated `vecwtab`.

## 2. `cmpltws` returns an uninitialized terminal weight

Minimal reproducer:
```c
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <scotch.h>

static SCOTCH_Num
query_weight(SCOTCH_Arch *arch, unsigned char pattern)
{
    SCOTCH_ArchDom dom;

    memset(&dom, pattern, sizeof(dom));

    if (SCOTCH_archDomTerm(arch, &dom, 1) != 0)
        return -1;

    return SCOTCH_archDomWght(arch, &dom);
}

int main(void)
{
    const SCOTCH_Num weights[] = {1, 7, 3, 9};
    SCOTCH_Arch arch;

    SCOTCH_archInit(&arch);

    if (SCOTCH_archCmpltws(&arch, 4, weights) != 0)
        return 2;

    SCOTCH_Num a = query_weight(&arch, 0xA5);
    SCOTCH_Num b = query_weight(&arch, 0x5A);

    printf(
        "terminal=1 expected=7 got=%lld and %lld\n",
        (long long)a,
        (long long)b
    );

    SCOTCH_archExit(&arch);
    return a == 7 && b == 7 ? 0 : 1;
}
```
Compile and run:
```console
$ cc repro-cmpltws-weight.c -lscotch -lscotcherr -o repro-cmpltws-weight
$ ./repro-cmpltws-weight
```
Observed result with SCOTCH 7.0.13:
```text
terminal=1 expected=7 got=-1515870811 and 1515870810
```
The returned value changes with the byte pattern used to initialize `SCOTCH_ArchDom`, demonstrating that the terminal weight is uninitialized.

`archCmpltwsDomTerm()` currently initializes only:
```c
domnptr->vertmin = domnnum;
domnptr->vertnbr = 1;
```
It does not initialize `domnptr->veloval`, which is subsequently returned by `SCOTCH_archDomWght()`.

Both regressions are independent of CPU architecture. The first breaks the error handling of the existing `cmpltw` API, while the second causes the newly introduced `cmpltws` API to return undefined data.

Please keep this PR in draft state until upstream fixes both issues or equivalent patches and regression tests are included.

written assisted by chatgpt/ checked manually by maintainer
