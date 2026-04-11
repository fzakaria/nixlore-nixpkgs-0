From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: 0-unstable-2025-11-15 -> 0-unstable-2026-04-11, disable strictflexarrays1 to fix build
Date: Sat, 11 Apr 2026 22:07:59 +0000
Message-ID: <509090.c4230265283@nixpkgs.nixlore.dev>
In-Reply-To: <509090@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090#issuecomment-4230265283
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please show the error, report upstream if it isn't already, and add a reference to the upstream issue in the code. Fixing the issue instead of disabling a security option would also be preferred…
```
======== 19:48:11 /build/source/bld/clib/intel/library/linux.386/mf_r =========
cc chipbug.obj
*** buffer overflow detected ***: terminated
Abort
Error(E42): Last command making (chipbug.obj) returned a bad status
Error(E02): Make execution terminated
<pmake -d build guitool .not .and         -h> => non-zero return: 512
Build failed
```
>So is it at compile-time, when OW is being built? Or at run-time, when OW is already built and being used to compile smth else?

~Compile time, yes~ Runtime - during the OW build itself. The `cc` in the log is the bootstrapped OW compiler (bwcc386), not GCC. It crashes when compiling OW's own C runtime.

@OPNA2608 Thanks for the feedback, putting this into draft and opening an issue upstream
