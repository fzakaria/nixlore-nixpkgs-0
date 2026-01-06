From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lla: fix build with gcc15
Date: Tue, 06 Jan 2026 15:17:57 +0000
Message-ID: <477232.c3715095631@nixpkgs.nixlore.dev>
In-Reply-To: <477232@nixpkgs.nixlore.dev>
References: <477232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477232#issuecomment-3715095631
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pluiedev The error happens when building `oniguruma`, a C library (that seems to be [no longer maintained](https://github.com/kkos/oniguruma)), which I assumed is brought in transitively through a Rust dependency since it's not specified in the `package.nix` file.

Not sure how to get a log from Hydra, but here's the log I get when trying to build on my machine:

```
error: Cannot build '/nix/store/yldq36b9wid4dw0gk22811lavm3fsgvd-lla-0.5.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/v0h8dacgxkpdrmi1h2wmxdxic20bzqhm-lla-0.5.0
       Last 25 log lines:
       >   cargo:warning= 1866 | i_callout_callout_list_set(UChar* key, CalloutTagVal e, void* arg)
       >   cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~~~~
       >   cargo:warning=oniguruma/src/regparse.c: In function 'callout_tag_table_clear':
       >   cargo:warning=oniguruma/src/regparse.c:1932:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
       >   cargo:warning= 1932 |     onig_st_foreach(t, i_free_callout_tag_entry, 0);
       >   cargo:warning=      |                        ^~~~~~~~~~~~~~~~~~~~~~~~
       >   cargo:warning=      |                        |
       >   cargo:warning=      |                        int (*)(OnigUChar *, CalloutTagVal,  void *) {aka int (*)(unsigned char *, long int,  void *)}
       >   cargo:warning=oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, CalloutTagVal,  void *)' {aka 'int (*)(unsigned char *, long int,  void *)'}
       >   cargo:warning=   55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
       >   cargo:warning=      |                               ^~~~~~~~~~~~~~~~
       >   cargo:warning=oniguruma/src/st.h:35:18: note: in definition of macro '_'
       >   cargo:warning=   35 | # define _(args) args
       >   cargo:warning=      |                  ^~~~
       >   cargo:warning=oniguruma/src/regparse.c:1922:1: note: 'i_free_callout_tag_entry' declared here
       >   cargo:warning= 1922 | i_free_callout_tag_entry(UChar* key, CalloutTagVal e, void* arg ARG_UNUSED)
       >   cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~~
       >
       >   --- stderr
       >
       >
       >   error occurred: Command "/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-5e59f873f6e96c6e/out" "-I" "oniguruma/src" "-DHAVE_UNISTD_H=1" "-DHAVE_SYS_TYPES_H=1" "-DHAVE_SYS_TIME_H=1" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-5e59f873f6e96c6e/out/c77b18e714869709-regparse.o" "-c" "oniguruma/src/regparse.c" with args cc did not execute successfully (status code exit status: 1).
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/yldq36b9wid4dw0gk22811lavm3fsgvd-lla-0.5.0.drv
```
