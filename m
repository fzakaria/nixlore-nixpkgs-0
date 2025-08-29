From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ecm
Date: Fri, 29 Aug 2025 22:04:42 +0000
Message-ID: <437228.c3238386373@nixpkgs.nixlore.dev>
In-Reply-To: <437228@nixpkgs.nixlore.dev>
References: <437228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437228#issuecomment-3238386373
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails between Hydra [good](https://hydra.nixos.org/build/303514082#tabs-buildinputs) and [bad](https://hydra.nixos.org/build/305747644#tabs-buildinputs). I bisected it further and ecm starts failing with bad nixpkgs commit 88686e2fe3a9657520a7bed0e0eb53e736345485, last good commit is 2a9a83e489e867280f65ae00fc61dc14be1de883.

The issue looks to me more like gmp CFLAGS leaking into ecm than a problem in ecm itself.

Building gmp for the good and bad commits, then diffing shows:

```console
$ diffoscope --exclude-directory-metadata recursive /nix/store/iqy1d4y7c47wpz61hhnamww4p86y27ih-gmp-6.3.0-dev  /nix/store/nbqvpf8x74nvdvm5yv5zmwsk4wlp0avq-gmp-6.3.0-dev
--- /nix/store/iqy1d4y7c47wpz61hhnamww4p86y27ih-gmp-6.3.0-dev
+++ /nix/store/nbqvpf8x74nvdvm5yv5zmwsk4wlp0avq-gmp-6.3.0-dev
│   --- /nix/store/iqy1d4y7c47wpz61hhnamww4p86y27ih-gmp-6.3.0-dev/include
├── +++ /nix/store/nbqvpf8x74nvdvm5yv5zmwsk4wlp0avq-gmp-6.3.0-dev/include
│ │   --- /nix/store/iqy1d4y7c47wpz61hhnamww4p86y27ih-gmp-6.3.0-dev/include/gmp.h
│ ├── +++ /nix/store/nbqvpf8x74nvdvm5yv5zmwsk4wlp0avq-gmp-6.3.0-dev/include/gmp.h
│ │ @@ -2328,15 +2328,15 @@
│ │    GMP_ERROR_SQRT_OF_NEGATIVE = 4,
│ │    GMP_ERROR_INVALID_ARGUMENT = 8,
│ │    GMP_ERROR_MPZ_OVERFLOW = 16
│ │  };
│ │
│ │  /* Define CC and CFLAGS which were used to build this version of GMP */
│ │  #define __GMP_CC "gcc"
│ │ +#define __GMP_CFLAGS "-std=c99"
│ │ -#define __GMP_CFLAGS "-O2 -pedantic -fomit-frame-pointer -m64"
│ │
│ │  /* Major version number is the value of __GNU_MP__ too, above. */
│ │  #define __GNU_MP_VERSION            6
│ │  #define __GNU_MP_VERSION_MINOR      3
│ │  #define __GNU_MP_VERSION_PATCHLEVEL 0
│ │  #define __GNU_MP_RELEASE (__GNU_MP_VERSION * 10000 + __GNU_MP_VERSION_MINOR * 100 + __GNU_MP_VERSION_PATCHLEVEL)
...
```

I don't know yet the mechanism by which the gmp CFLAGS end up in ecm, but comparing the ecm build logs show the difference:

* good:
  ```
  gcc -DHAVE_CONFIG_H -I.  -DOUTSIDE_LIBECM   -g -W -Wall -Wundef -O2 -pedantic -fomit-frame-pointer -m64 -c -o ecm-main.o `test -f 'main.c' || echo './'`main.c
  ```
* bad:
  ```
  gcc -DHAVE_CONFIG_H -I.  -DOUTSIDE_LIBECM   -g -W -Wall -Wundef -pedantic -std=c99 -c -o ecm-main.o `test -f 'main.c' || echo './'`main.c
  ```

Note: both versions use the same gcc 14.3.0.
Kind ping to @KAction who authored change 88686e2fe3a96 to gmp.
