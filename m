From: "jamespeapen" <jamespeapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: add libdeflate as a build dependency
Date: Wed, 25 Feb 2026 15:42:26 +0000
Message-ID: <492537.c3960187614@nixpkgs.nixlore.dev>
In-Reply-To: <492537@nixpkgs.nixlore.dev>
References: <492537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492537#issuecomment-3960187614
X-GitHub-Login: jamespeapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build `deeptools` and `deeptools.dist` without error but `vep` and `hap-py` fail on both this commit and its parent. The errors seem unrelated to libdeflate.

## `nixpkgs-review` result (this pr)

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package hap-py --package deeptools.dist --package vep --package deeptools`
Commit: `75642724eff74b689fed49fcc4143ba9568eed3a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hap-py
- vep

  :white_check_mark: 2 packages built:

- deeptools
- deeptools.dist (deeptools.dist.dist)

## `nixpkgs-review` result (previous commit)

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package hap-py --package deeptools.dist --package vep --package deeptools`
Commit: `9287dcadcfa8fd726957d0ea8313f68c9fd912b0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hap-py
- vep

  :white_check_mark: 2 packages built:

- deeptools
- deeptools.dist (deeptools.dist.dist)

## Logs

vep
```
> bedTabix.c:32:13: error: conflicting types for 'bedTabixReadFirstBed'; have 'struct bed *(struct bedTabixFile *, char *, int,  int,  struct bed * (*)(void *))'
>    32 | struct bed *bedTabixReadFirstBed(struct bedTabixFile *btf, char *chrom, int start, int end, struct bed * (*loadBed)(void *tg))
>       |             ^~~~~~~~~~~~~~~~~~~~
> In file included from bedTabix.c:1:
> ../inc/bedTabix.h:20:13: note: previous declaration of 'bedTabixReadFirstBed' with type 'struct bed *(struct bedTabixFile *, char *, int,  int,  struct bed * (*)(void))'
>    20 | struct bed *bedTabixReadFirstBed(struct bedTabixFile *btf, char *chrom, int start, int end, struct bed * (*loadBed)());
>       |             ^~~~~~~~~~~~~~~~~~~~
> bedTabix.c:45:13: error: conflicting types for 'bedTabixReadBeds'; have 'struct bed *(struct bedTabixFile *, char *, int,  int,  struct bed * (*)(void *))'
>    45 | struct bed *bedTabixReadBeds(struct bedTabixFile *btf, char *chrom, int start, int end, struct bed * (*loadBed)(void *tg))
>       |             ^~~~~~~~~~~~~~~~
> ../inc/bedTabix.h:23:13: note: previous declaration of 'bedTabixReadBeds' with type 'struct bed *(struct bedTabixFile *, char *, int,  int,  struct bed * (*)(void))'
>    23 | struct bed *bedTabixReadBeds(struct bedTabixFile *btf, char *chromName, int winStart, int winEnd, struct bed * (*loadBed)());
>       |             ^~~~~~~~~~~~~~~~
> make[1]: *** [../inc/common.mk:419: bedTabix.o] Error 1
```
hap-py
```
Reason: builder failed with exit code 2.
Output paths: /nix/store/ba76mbiw2b6n4cq0pyddnb3kc0qc88bd-hap.py-0.3.15
Last 25 log lines:
>   264 |                     table.set(genotype_agg_prefix, _S(METRICS::TRUTH_TOTAL) + "." + genotype, l.totalTruth());
>       |                                                                                                 ^~~~~~~~~~
> /build/source/src/c++/lib/tools/RocOutput.cpp:265:97: error: 'const struct roc::Level' has no member named 'totalQuery'
>   265 |                     table.set(genotype_agg_prefix, _S(METRICS::QUERY_TOTAL) + "." + genotype, l.totalQuery());
>       |                                                                                                 ^~~~~~~~~~
> /build/source/src/c++/lib/tools/RocOutput.cpp: In member function 'void roc::ROCOutput::write(std::ostream&)':
> /build/source/src/c++/lib/tools/RocOutput.cpp:278:29: error: 'OBS_FLAG_HET' is not a member of 'roc'
>   278 |             {"het",    roc::OBS_FLAG_HET},
>       |                             ^~~~~~~~~~~~
> /build/source/src/c++/lib/tools/RocOutput.cpp:279:29: error: 'OBS_FLAG_HETALT' is not a member of 'roc'
>   279 |             {"hetalt", roc::OBS_FLAG_HETALT},
>       |                             ^~~~~~~~~~~~~~~
> /build/source/src/c++/lib/tools/RocOutput.cpp:280:29: error: 'OBS_FLAG_HOMALT' is not a member of 'roc'
>   280 |             {"homalt", roc::OBS_FLAG_HOMALT},
>       |                             ^~~~~~~~~~~~~~~
> /build/source/src/c++/lib/tools/RocOutput.cpp:282:9: error: could not convert '{{"het", <expression error>}, {"hetalt", <expression error>}, {"homalt", <expression error>}, {"*", 0}}' from '<brace-enclosed initializer list>' to 'const std::__cxx11::list<std::pair<std::__cxx11::basic_string<char>, long unsigned int> >'
>   282 |         };
>       |         ^
>       |         |
>       |         <brace-enclosed initializer list>
> make[2]: *** [src/c++/lib/CMakeFiles/haplotypes.dir/build.make:401: src/c++/lib/CMakeFiles/haplotypes.dir/tools/RocOutput.cpp.o] Error 1
> [ 30%] Linking CXX static library ../../lib/libjsoncpp.a
> [ 30%] Built target jsoncpp
> make[1]: *** [CMakeFiles/Makefile2:381: src/c++/lib/CMakeFiles/haplotypes.dir/all] Error 2
> make: *** [Makefile:136: all] Error 2

```
I also tried adding vep and hap-py to a dev shell and got the same build errors for them:

flake.nix
```nix

{
  description = "VEP development environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            vep
            hap-py
          ];
        };
      }
    );
}
```
