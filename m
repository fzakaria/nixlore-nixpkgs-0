From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.20.1 -> 1.21.0
Date: Sun, 05 Jul 2026 17:45:48 +0000
Message-ID: <535034.c4887020134@nixpkgs.nixlore.dev>
In-Reply-To: <535034@nixpkgs.nixlore.dev>
References: <535034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535034#issuecomment-4887020134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke compilation for me for some reason, I am not sure why exactly, maybe because I set cudaCapabilities

```
ucx>   LN       .libs/libuct_ib_mlx5.so.0.0.0
ucx> make[5]: Leaving directory '/build/source/src/uct/ib/mlx5'
ucx> Making all in gdaki
ucx> make[5]: Entering directory '/build/source/src/uct/ib/mlx5/gdaki'
ucx> make[5]: *** No rule to make target 'gpunetio/common/doca_gpunetio_verbs_def.h', needed by 'all-am'.  Stop.
ucx> make[5]: *** Waiting for unfinished jobs....
ucx>   CC       libuct_ib_mlx5_gda_la-gdaki.lo
ucx> gdaki.c:26:10: fatal error: gpunetio/common/doca_gpunetio_verbs_def.h: No such file or directory
ucx>    26 | #include "gpunetio/common/doca_gpunetio_verbs_def.h"
ucx>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ucx> compilation terminated.
ucx> make[5]: *** [Makefile:716: libuct_ib_mlx5_gda_la-gdaki.lo] Error 1
ucx> make[5]: Leaving directory '/build/source/src/uct/ib/mlx5/gdaki'
ucx> make[4]: *** [Makefile:1013: all-recursive] Error 1
ucx> make[4]: Leaving directory '/build/source/src/uct/ib/mlx5'
ucx> make[3]: *** [Makefile:992: all-recursive] Error 1
ucx> make[3]: Leaving directory '/build/source/src/uct/ib'
ucx> make[2]: *** [Makefile:1226: all-recursive] Error 1
ucx> make[2]: Leaving directory '/build/source/src/uct'
ucx> make[1]: *** [Makefile:811: all-recursive] Error 1
ucx> make[1]: Leaving directory '/build/source'
ucx> make: *** [Makefile:675: all] Error 2
error: Cannot build '/nix/store/ki8s2kr5zrz1v288krvr63w9q71jmv3c-ucx-1.21.0.drv'.
```

#538738
