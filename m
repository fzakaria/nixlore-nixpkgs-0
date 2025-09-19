From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt-libc cross to ppc64-musl
Date: Fri, 19 Sep 2025 15:06:55 +0000
Message-ID: <443728.c3312570589@nixpkgs.nixlore.dev>
In-Reply-To: <443728@nixpkgs.nixlore.dev>
References: <443728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443728#issuecomment-3312570589
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think the code in question is just not taking into account that musl is (seemingly?) opting out of the 128-bit long double silliness on POWER:
```
Supported Targets
-----------------

musl can be built for the following CPU instruction set architecture
and ABI combinations:

[...]

* PowerPC64
    * Both little and big endian variants are supported
    * Compiler toolchain must provide 64-bit long double, not IBM 
      double-double or IEEE quad
```
```c
#include <stdio.h>

int main (void) {
  printf ("sizeof (long double): %zu\n", sizeof (long double));
  printf ("sizeof (double): %zu\n", sizeof (double));
  printf ("sizeof (unsigned long long): %zu\n", sizeof (unsigned long long));

  return 0;
}
```
```
puna@Yubel ~> /nix/store/w8n2g660ik27gi5flm1vyzb33nrla2dn-test-powerpc64-unknown-linux-gnuabielfv1-0-local/bin/bla 
sizeof (long double): 16
sizeof (double): 8
sizeof (unsigned long long): 8
puna@Yubel ~> /nix/store/13kqcg55xk2b506vvc7zg40jq6xjimnp-test-powerpc64-unknown-linux-musl-0-local/bin/bla 
sizeof (long double): 8
sizeof (double): 8
sizeof (unsigned long long): 8
```
I'll poke upstream about this.
