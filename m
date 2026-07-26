From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 16:54:44 +0000
Message-ID: <545925.c5084463657@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925#issuecomment-5084463657
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some digging on my end and not having thread-local support seems to resonate quite a bit with what I am seeing. If I use regular ntl I get a failure of this kind:

```
clang++  -o src/sage/libs/eclib/mwrank.cpython-314-darwin.so src/sage/libs/eclib/mwrank.cpython-314-darwin.so.p/meson-generated_src_sage_libs_eclib_mwrank.pyx.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -Wl,-undefined,dynamic_lookup -bundle -Wl,-undefined,dynamic_lookup 
/nix/store/rdygrnmrxhmzsrg63wb6m8mx8mcmad7n-eclib-20250627/lib/libec.dylib -lecl 
/nix/store/saaj0vlz8bmxd8z5l3a6wm85ss8fdbv8-flint-3.6.0/lib/libflint.dylib 
/nix/store/c8i80yixjlm4ljgyg96bx57nalcbpsly-gmp-with-cxx-6.3.0/lib/libgmp.dylib 
/nix/store/72vjb4bvkbb0ykglvdndvqplrhpsl8v7-mpfr-4.2.2/lib/libmpfr.dylib
ld: illegal thread local variable reference to regular symbol __ZN3NTL2RR4precE for architecture arm64
```

This is about `NTL::RR::prec`, in NTL/RR.h:

```
static NTL_CHEAP_THREAD_LOCAL long prec;
static void SetPrecision(long p);
static long precision() { return prec; }
```

https://github.com/libntl/ntl/blob/v11.6.0/include/NTL/RR.h#L44-L50
