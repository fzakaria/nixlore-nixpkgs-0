From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: 3.5.3 -> 3.6.0
Date: Fri, 26 Sep 2025 11:09:16 +0000
Message-ID: <446267.c3338170275@nixpkgs.nixlore.dev>
In-Reply-To: <446267@nixpkgs.nixlore.dev>
References: <446267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446267#issuecomment-3338170275
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you post the `nix log` of the failure when it wasn't present? Someone might be able to work out why.

```
WARNING:

configure was unable to find CUnit which is required for unit testing.
In order to enable unit testing, you must install CUnit and then re-run configure.

make[3]: Leaving directory '/build/source/raster/test/cunit'
make[2]: Leaving directory '/build/source/raster/test'
make[1]: Leaving directory '/build/source/raster'
---- Making check-unit in loader
make[1]: Entering directory '/build/source/loader'
make -C cunit check
make[2]: Entering directory '/build/source/loader/cunit'
clang -std=gnu11 -g -O2 -fno-math-errno -fno-signed-zeros -Wall -O2   -I/nix/store/rp43qa8phl8p292shlbc1qjlspbd0c4v-proj-9.6.1-dev/include -I./.. -I../../liblwgeom -I../../liblwgeom -I.. -I/nix/store/d2ibs3vvdx8wrqrl156f9vw8xly0f164-geos-3.13.1/include -I/nix/store/rp43qa8phl8p292shlbc1qjlspbd0c4v-proj-9.6.1-dev/include -I/nix/store/2fsgdi564k14cnjnc3gqgv4m5zhxjh9v-protobuf-c-1.5.2-dev/include -I/nix/store/m5dp1myjmpqkm2x2xfz106lagapcv80s-libxml2-2.14.5-dev/include/libxml2  -I/nix/store/ca60kjg7pc1klvpzcib03jbqhncwhsy1-json-c-0.18-dev/include/json-c -I/nix/store/72h14sy4adsdal4fbhyhmqr4c3dang60-pcre2-10.44-dev/include -DNDEBUG   -I/nix/store/l8m7mbvqxdi9bd5apl8s49kjpnzrcv6c-postgresql-17.6-dev/include -c -o cu_shp2pgsql.o cu_shp2pgsql.c
In file included from cu_shp2pgsql.c:12:
./cu_shp2pgsql.h:18:10: fatal error: 'CUnit/Basic.h' file not found
   18 | #include "CUnit/Basic.h"
      |          ^~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:112: cu_shp2pgsql.o] Error 1
make[2]: Leaving directory '/build/source/loader/cunit'
make[1]: *** [Makefile:184: check-unit] Error 2
make[1]: Leaving directory '/build/source/loader'
make: *** [GNUmakefile:36: check-unit] Error 1
stopping postgresql
```

It works for me when I move `cunit` from `nativeCheckInputs` to `checkInputs`. It seems like `cunit` is actually a build-dependency for the check-phase, not a tool that is run itself. I assume `cunit` is used to *build* the test runner, which is then executed?

(it should certainly not be in `buildInputs`)
