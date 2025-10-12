From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: disable tests for musl
Date: Sun, 12 Oct 2025 00:40:44 +0000
Message-ID: <451044.c3393774930@nixpkgs.nixlore.dev>
In-Reply-To: <451044@nixpkgs.nixlore.dev>
References: <451044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451044#issuecomment-3393774930
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All these test failures seem to stem from the fact that the `$!` in the Perl test scripts returns the `strerror` result using the libc that is linked with Perl. Which is not musl Perl:

```
$ ldd /nix/store/bvp4jwn1ibkjh7yhr2mlcxxd908y4x4v-perl-5.40.0/bin/perl
	linux-vdso.so.1 (0x0000ffffbf23c000)
	libperl.so => /nix/store/bvp4jwn1ibkjh7yhr2mlcxxd908y4x4v-perl-5.40.0/lib/perl5/5.40.0/aarch64-linux-thread-multi/CORE/libperl.so (0x0000ffffbede0000)
	libpthread.so.0 => /nix/store/62yvg9afjvmwa8z17arn4giqmjzg2xd2-glibc-2.40-66/lib/libpthread.so.0 (0x0000ffffbedb0000)
	libdl.so.2 => /nix/store/62yvg9afjvmwa8z17arn4giqmjzg2xd2-glibc-2.40-66/lib/libdl.so.2 (0x0000ffffbed80000)
	libm.so.6 => /nix/store/62yvg9afjvmwa8z17arn4giqmjzg2xd2-glibc-2.40-66/lib/libm.so.6 (0x0000ffffbecd0000)
	libcrypt.so.2 => /nix/store/3vx4bz3x26xl2j2c7lxq8v5hlx02v5ix-libxcrypt-4.4.38/lib/libcrypt.so.2 (0x0000ffffbec90000)
	libutil.so.1 => /nix/store/62yvg9afjvmwa8z17arn4giqmjzg2xd2-glibc-2.40-66/lib/libutil.so.1 (0x0000ffffbec60000)
	libc.so.6 => /nix/store/62yvg9afjvmwa8z17arn4giqmjzg2xd2-glibc-2.40-66/lib/libc.so.6 (0x0000ffffbea80000)
	/nix/store/62yvg9afjvmwa8z17arn4giqmjzg2xd2-glibc-2.40-66/lib/ld-linux-aarch64.so.1 => /nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/ld-linux-aarch64.so.1 (0x0000ffffbf1f0000)
```

So then when the test script compares the error as reported by openssl (statically linked with musl) and strerror as returned by Perl for the same errno (dynamically linked with glibc), these don't match. I think we could try to make use of `pkgs{Musl,Static}.perl` when running the tests, so that both `openssl` binaries and `perl` use the same `strerror` representations.

Naively, I tried to replace `perl` from `nativeBuildInputs` in `openssl` derivation with `pkgs{Musl,Static}.perl`, but this results in a recursion because `fetchurl` uses `perl`. I am not sure how to solve this, maybe you have ideas.
