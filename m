From: "martijnbastiaan" <martijnbastiaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghdl-gcc
Date: Wed, 01 Oct 2025 08:06:02 +0000
Message-ID: <447662.c3355211469@nixpkgs.nixlore.dev>
In-Reply-To: <447662@nixpkgs.nixlore.dev>
References: <447662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447662#issuecomment-3355211469
X-GitHub-Login: martijnbastiaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal reproducer would be to checkout `nixpkgs` and run:

```
nix-build -A ghdl-gcc.passthru.tests
```

This fails. One of the things I can see is:

```
/build/source/gcc-14.3.0/libcc1/configure: line 6594: /usr/bin/file: No such file or directory
```

which happens in a case:

```
x86_64-*kfreebsd*-gnu|x86_64-*linux*|powerpc*-*linux*| \
s390*-*linux*|s390*-*tpf*|sparc*-*linux*)
  # Find out which ABI we are using.
  echo 'int i;' > conftest.$ac_ext
  if { { eval echo "\"\$as_me\":${as_lineno-$LINENO}: \"$ac_compile\""; } >&5
  (eval $ac_compile) 2>&5
  ac_status=$?
  $as_echo "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
  test $ac_status = 0; }; then
    case `/usr/bin/file conftest.o` in
      *32-bit*)
```

Not sure what the correct course of action is: do we patch the configure script? Or can we somehow make `file` available under `/usr/bin`?
