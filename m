From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprime: 30.19b21 -> 31.04b02, modernize, add doc
Date: Sun, 01 Mar 2026 23:44:25 +0000
Message-ID: <495350.c3981318415@nixpkgs.nixlore.dev>
In-Reply-To: <495350@nixpkgs.nixlore.dev>
References: <495350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495350#issuecomment-3981318415
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's trying to compile it with GCC on darwin. It should be using `clang`...
```
Running phase: buildPhase
make : on entre dans le répertoire « /nix/var/nix/builds/nix-65327-1850781140/source/gwnum »
MACOSX_DEPLOYMENT_TARGET=10.9 gcc -I.. -I../sqlite-amalgamation-3420000 -O2 -std=gnu99 -DX86_64 -m64 -fno-exceptions -c cpuid.c
MACOSX_DEPLOYMENT_TARGET=10.9 gcc -I.. -I../sqlite-amalgamation-3420000 -O2 -std=gnu99 -DX86_64 -m64 -fno-exceptions -c gwnum.c
MACOSX_DEPLOYMENT_TARGET=10.9 gcc -I.. -I../sqlite-amalgamation-3420000 -O2 -std=gnu99 -DX86_64 -m64 -fno-exceptions -c gwtables.c
MACOSX_DEPLOYMENT_TARGET=10.9 g++ -I.. -I../qd -O2 -DX86_64 -std=c++11 -m64 -fno-exceptions -fno-rtti -Wno-stdlibcxx-not-found -c gwthread.cpp
sh: line 1: g++: command not found
sh: line 1: gcc: command not found
sh: line 1: gcc: command not found
sh: line 1: gcc: command not found
make: *** [makemac:60: gwthread.o] Error 127
make: *** Attente des tâches non terminées....
make: *** [makemac:57: gwtables.o] Error 127
make: *** [makemac:57: gwnum.o] Error 127
make: *** [makemac:57: cpuid.o] Error 127
```
