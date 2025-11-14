From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_net: 0.19.7 -> 0.20.2
Date: Fri, 14 Nov 2025 08:25:59 +0000
Message-ID: <461244.c3531554685@nixpkgs.nixlore.dev>
In-Reply-To: <461244@nixpkgs.nixlore.dev>
References: <461244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461244#issuecomment-3531554685
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postgresqlPackages.pg_net` fails to build for darwin right now. IIRC, this was not introduced with this update, but started to fail earlier on staging.

@steve-chavez maybe you could have a look?
```
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -std=c11 -Wextra -Wall -Werror -Wno-declaration-after-statement -Wno-vla -Wno-long-long -fvisibility=hidden  -DEXTVERSION=\"0.20.1\" -I. -I./ -I/nix/store/8pshmbdf0bkk1liyrfazm53xnnpv82pf-postgresql-18.1-dev/include/server -I/nix/store/8pshmbdf0bkk1liyrfazm53xnnpv82pf-postgresql-18.1-dev/include/internal -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -I/nix/store/cblnb2hi8vqfrzy5wzpjzl0zg14lmr21-libxml2-2.15.1-dev/include/libxml2 -I/nix/store/cmv3nj366x5v36a2yvkrw47zd95mb9ms-lz4-1.10.0-dev/include -I/nix/store/51frgp7qfgmnx7kzqw348pr0vvfjz151-zstd-1.5.7-dev/include -I/nix/store/m250l61kib79a3vz9ssgdvin32p02x9p-icu4c-76.1-dev/include    -c -o src/core.o src/core.c
src/core.c:280:19: error: object backing the pointer 'error_msg' will be destroyed at the end of the full-expression [-Werror,-Wdangling-assignment]
  280 |       error_msg = detailed_timeout_strerror(handle->ez_handle, handle->timeout_milliseconds).msg;
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [<builtin>: src/core.o] Error 1
```
