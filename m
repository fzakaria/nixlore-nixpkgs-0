From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeebsd: Fix cross compilation
Date: Tue, 28 Oct 2025 16:19:34 +0000
Message-ID: <456250.c3457351493@nixpkgs.nixlore.dev>
In-Reply-To: <456250@nixpkgs.nixlore.dev>
References: <456250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456250#issuecomment-3457351493
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This definitely fixes pkgsCross.freebsd but I think it introduces a problem with native compilation on FreeBSD.

This morning I installed 15.0-BETA3, nix from ports, and got to building with your change. My aim was to get to the point of building GNU hello. I just noticed a failure in libthr that seems to be caused by the patch:

```
--- thr_printf.o ---
/var/nix/builds/nix-59558-4242883750/libthr-filtered-src/lib/libthr/thread/thr_printf.c:64:17: error: unknown attribute '__nonstring__' ignored [-Werror,-Wunknown-attributes]
   64 |         __attribute__((__nonstring__)) static const char digits[16] = "0123456789abcdef";
      |                        ^~~~~~~~~~~~~
--- thr_single_np.o ---
clang  -O2 -pipe -fno-common   -DPTHREAD_KERNEL -I/var/nix/builds/nix-59558-4242883750/libthr-filtered-src/lib/libc/include -I/var/nix/builds/nix-59558-4242883750/libthr-filtered-src/lib>
--- thr_printf.o ---
1 error generated.
*** [thr_printf.o] Error code 1

make: stopped in /var/nix/builds/nix-59558-4242883750/libthr-filtered-src/lib/libthr
1 error

make: stopped in /var/nix/builds/nix-59558-4242883750/libthr-filtered-src/lib/libthr
```

I committed the changes I needed for native compilation here: https://github.com/jonhermansen/nixpkgs/commit/0f0e3e2e425359a661b75ac47ca4d0f9f3b0f291

Mostly disabled some tests.

So I guess that these changes need to be made conditional depending on clang version? Does this mean that clang versions differ in the cross vs native path? That doesn't seem right
