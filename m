From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools: adjust version string to official build
Date: Sat, 01 Nov 2025 20:17:08 +0000
Message-ID: <426586.c3476760487@nixpkgs.nixlore.dev>
In-Reply-To: <426586@nixpkgs.nixlore.dev>
References: <426586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426586#issuecomment-3476760487
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had to re-add the surrounding `"` to get `cctools` to build on c9e62cb6727791c5e20980688cba3e607b13ecf7:

```
[1/276] Compiling C object libstuff.a.p/libstuff_apple_version.c.o
FAILED: [code=1] libstuff.a.p/libstuff_apple_version.c.o
clang -Ilibstuff.a.p -I. -I.. -I../include -I../include/stuff -fdiagnostics-color=always -DNDEBUG -Wall -Winvalid-pch -O3 -DCCTB_MACOS=YES -DCCTB_PROJECT=cctools -DCCTB_PROJVERS=cctools-1010.6 -DCCTB_VERSION=1010.6 -DCURRENT_PROJECT_VERSION=cctools-1010.6 -
DCODEDIRECTORY_SUPPORT -DLTO_SUPPORT -DCPU_TYPE_RISCV32=24 -MD -MQ libstuff.a.p/libstuff_apple_version.c.o -MF libstuff.a.p/libstuff_apple_version.c.o.d -o libstuff.a.p/libstuff_apple_version.c.o -c ../libstuff/apple_version.c
../libstuff/apple_version.c:34:32: error: expected ';' after top level declarator
   34 | const char apple_version[] = "" CURRENT_PROJECT_VERSION;
      |                                ^
      |                                ;
1 error generated.
```
