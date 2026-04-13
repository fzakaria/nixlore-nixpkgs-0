From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix86: init at 26.04
Date: Mon, 13 Apr 2026 08:47:55 +0000
Message-ID: <499514.c4235068734@nixpkgs.nixlore.dev>
In-Reply-To: <499514@nixpkgs.nixlore.dev>
References: <499514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499514#issuecomment-4235068734
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I notice about the test results is that all the 32-bit ones fail

Indeed, and it's because `libc6:i386` is missing from the rootfs:

```shellSession
$ ./felix86 /tmp/Ubuntu-24_1.04/tests/fex-gcc-target-tests-bins/32/980414-1.c.gcc-target-test-32
felix86 26.04
Linux 6.19
Environment:
FELIX86_ROOTFS=/tmp/Ubuntu-24_1.04
Extensions enabled for the recompiler: g,v,c,Zba,Zbb,Zbs,Zbc,zacas,zicond,zfa,zvbb,zvkned,zvfhmin,zicclsm
File /tmp/Ubuntu-24_1.04/usr/lib/ld-linux.so.2 does not exist
src/felix86/hle/filesystem.hpp:149 (Thread: 48269) Failed to load interpreter ELF file /tmp/Ubuntu-24_1.04/usr/lib/ld-linux.so.2
```

Which is odd because it's specified in the [rootfs generation](https://github.com/felix86-emu/rootfs/blob/513648ad94330f4ab9a7b245c58d924cd2a8183a/Ubuntu-24.04/Ubuntu.sh#L11).
