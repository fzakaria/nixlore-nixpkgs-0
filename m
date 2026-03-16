From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: use -static-pie rather than -static
Date: Mon, 16 Mar 2026 09:52:25 +0000
Message-ID: <500172.c4066433851@nixpkgs.nixlore.dev>
In-Reply-To: <500172@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172#issuecomment-4066433851
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Need to swap to a new NIX_CFLAGS_LINK_BEFORE as -static-pie and -shared take last one wins, while -static and -shared always had -shared win.

This does not match [upstream docs](https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Spec-Files.html):

> %{S:X; T:Y; :D}
>    If S is given to GCC, substitutes X; else if T is given to GCC, substitutes Y; else substitutes D. There can be as many clauses as you need. This may be combined with ., ,, !, |, and * as needed.

Indeed, when trying to build `pkgsStatic.libev` I run into `configure` failing with
```
configure:3284: x86_64-unknown-linux-musl-gcc   -static conftest.c  >&5
/nix/store/6vibiynr59q23bam33r92dpwzhmd5z5v-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/lv900x2425778r3zn4m67g25fivw393m-x86_64-unknown-linux-musl-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-musl/15.2.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a PIE object
/nix/store/6vibiynr59q23bam33r92dpwzhmd5z5v-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
```
And looking at the output of `-dumpspecs` I get:
```
*startfile:
%{!mandroid|tno-android-ld:%{shared:;      pg|p|profile:%{static-pie:grcrt1.o%s;:gcrt1.o%s};      static:crt1.o%s;      static-pie:rcrt1.o%s;      !no-pie:Scrt1.o%s;      :crt1.o%s} crti.o%s    %{static:crtbeginT.o%s;      shared|static-pie|!no-pie:crtbeginS.o%s;      :crtbegin.o%s}    %{fvtable-verify=none:%s;      fvtable-verify=preinit:vtv_start_preinit.o%s;      fvtable-verify=std:vtv_start.o%s} ;:%{shared: crtbegin_so%O%s;:  %{static: crtbegin_static%O%s;: crtbegin_dynamic%O%s}}}
```
Which looks like it's coming directly from the built-in defaults at:
https://github.com/gcc-mirror/gcc/blob/master/gcc/config/gnu-user.h#L51-L65

If the selection process is as documented, the error does not come as a surprise. I'm surprised why upstream has ordered it this way tho, I'd certainly prefer it to fail to link in case any code can not be relocated, if I use `-pie`/`-static-pie`, no matter if `static` is present or not.
