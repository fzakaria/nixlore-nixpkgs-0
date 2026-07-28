From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Tue, 28 Jul 2026 16:46:55 +0000
Message-ID: <542871.rc3667521512@nixpkgs.nixlore.dev>
In-Reply-To: <542871.rc3655506061@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev> <542871.rc3655506061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#discussion_r3667521512
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -71,18 +73,32 @@ stdenv.mkDerivation (
> [...]
> +
> +    postFixup = ''
> +      if test -e $out/nix-support/propagated-build-inputs; then
> +          ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
> +      fi
> +
> +      find $out -type f \( -name '*.so' -o -name '*.dylib' \) -exec \
> +        remove-references-to -t ${stdenv.cc} -t ${stdenv.cc.cc} {} +

Here's what I found using nixpkgs-unstable (20535e48e12c86043b577b8518234ff5dbb26957):

```console
$ farver=/nix/store/z874q2j95c3lw17cfrf74imwbgx1wngd-r-farver-2.1.2
$ so=/nix/store/z874q2j95c3lw17cfrf74imwbgx1wngd-r-farver-2.1.2/library/farver/libs/farver.so
$ gcc=/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0
$ nix --extra-experimental-features nix-command why-depends "$farver" "$gcc"
/nix/store/z874q2j95c3lw17cfrf74imwbgx1wngd-r-farver-2.1.2
└───/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0
$ patchelf --print-rpath "$so"
/nix/store/yhzmsfl769rm1y7km56785wf1m9qwgdp-R-4.6.0/lib/R/lib:/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib:/nix/store/8lahnh9pn3lrrnhax5nk7ibvjcbjmnkm-gcc-15.2.0-lib/lib
$ patchelf --print-needed "$so"
libR.so
libstdc++.so.6
libm.so.6
libgcc_s.so.1
libc.so.6
$ readelf --debug-dump=decodedline "$so" | sort -u | grep "$gcc"
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/alloc_traits.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/allocator.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/basic_string.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/basic_string.tcc:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/char_traits.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/charconv.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/functional_hash.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/hashtable.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/hashtable_policy.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/new_allocator.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/predefined_ops.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/std_abs.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_construct.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_function.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_iterator.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_pair.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/unordered_map.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/cmath:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/ext/alloc_traits.h:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/tuple:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/typeinfo:
```

That library references some header files in `gcc` derivation but actually only require `gcc-15.2.0-lib` at runtime. `remove-references-to` gets the job done, but if there's a more elegant way to workaround that, I'd be up for it
