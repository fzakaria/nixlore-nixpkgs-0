From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Thu, 22 Oct 2026 17:06:01 +0000
Message-ID: <565558.rc4351219582@nixpkgs.nixlore.dev>
In-Reply-To: <565558.patch.3b9037f9f831@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev> <565558.patch.3b9037f9f831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#discussion_r4351219582
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/fix-tst-ptrguard-static-dlopen.patch b/pkgs/development/libraries/glibc/fix-tst-ptrguard-static-dlopen.patch
> @@ -0,0 +1,11 @@
> +diff -ubr a/elf/Makefile b/elf/Makefile
> +--- a/elf/Makefile	2026-10-14 21:26:27.744173355 +0100
> ++++ b/elf/Makefile	2026-10-14 21:26:55.922866628 +0100
> +@@ -3240,6 +3240,7 @@
> + 
> + $(objpfx)tst-ptrguard-static-dlopen.out: \
> +   $(objpfx)tst-ptrguard-static-dlopen-mod.so
> ++tst-ptrguard-static-dlopen-ENV = $(static-dlopen-environment)

That sounds like a bug to me then, can we upstream this?
