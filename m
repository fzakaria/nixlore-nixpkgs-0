From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Mon, 01 Sep 2025 22:51:01 +0000
Message-ID: <439351.c3243350120@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#issuecomment-3243350120
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 was not able to cross build _with_ uutils: `nix build .#pkgsUutils.pkgsCross.aarch64-multiplatform.hello`
```
$ nix log /nix/store/b7cki0sv1r1j87c0b25kgbyh04v9d11j-glibc-2.40-66.drv
./../include/libc-symbols.h:472:33: error: ‘__EI___memrchr’ aliased to undefined symbol ‘__GI___memrchr’
  472 |   extern thread __typeof (name) __EI_##name \
      |                                 ^~~~~
./../include/libc-symbols.h:468:3: note: in expansion of macro ‘__hidden_ver2’
  468 |   __hidden_ver2 (, local, internal, name)
      |   ^~~~~~~~~~~~~
./../include/libc-symbols.h:476:41: note: in expansion of macro ‘__hidden_ver1’
  476 | #  define hidden_def(name)              __hidden_ver1(__GI_##name, name, name);
      |                                         ^~~~~~~~~~~~~
./../include/libc-symbols.h:557:32: note: in expansion of macro ‘hidden_def’
  557 | # define libc_hidden_def(name) hidden_def (name)
      |                                ^~~~~~~~~~
../sysdeps/x86_64/multiarch/memrchr.c:30:1: note: in expansion of macro ‘libc_hidden_def’
   30 | libc_hidden_def (__memrchr)
      | ^~~~~~~~~~~~~~~
../sysdeps/x86_64/multiarch/memrchr.c:31:24: warning: ‘memrchr’ alias between functions of incompatible types ‘void *(const void *, int,  long unsigned int)’ and ‘void * (*(void))(const void *, int,  size_t)’ {aka ‘void * (*(void))(const void *, int,  long unsigned int)’} [-Wattribute-alias=]
   31 | weak_alias (__memrchr, memrchr)
      |                        ^~~~~~~
./../include/libc-symbols.h:155:26: note: in definition of macro ‘_weak_alias’
  155 |   extern __typeof (name) aliasname __attribute__ ((weak, alias (#name))) \
      |                          ^~~~~~~~~
../sysdeps/x86_64/multiarch/memrchr.c:31:1: note: in expansion of macro ‘weak_alias’
   31 | weak_alias (__memrchr, memrchr)
      | ^~~~~~~~~~
../sysdeps/x86_64/multiarch/memrchr.c:29:44: note: aliased declaration here
   29 | libc_ifunc_redirected (__redirect_memrchr, __memrchr, IFUNC_SELECTOR ());
      |                                            ^~~~~~~~~
./../include/libc-symbols.h:672:25: note: in definition of macro ‘__ifunc_resolver’
  672 |   __typeof (type_name) *name##_ifunc (__VA_ARGS__)                      \
      |                         ^~~~
./../include/libc-symbols.h:710:3: note: in expansion of macro ‘__ifunc_args’
  710 |   __ifunc_args (type_name, name, expr, init, arg)
      |   ^~~~~~~~~~~~
./../include/libc-symbols.h:797:3: note: in expansion of macro ‘__ifunc’
  797 |   __ifunc (redirected_name, name, expr, void, INIT_ARCH)
      |   ^~~~~~~
../sysdeps/x86_64/multiarch/memrchr.c:29:1: note: in expansion of macro ‘libc_ifunc_redirected’
   29 | libc_ifunc_redirected (__redirect_memrchr, __memrchr, IFUNC_SELECTOR ());
      | ^~~~~~~~~~~~~~~~~~~~~
In file included from <command-line>:
```
