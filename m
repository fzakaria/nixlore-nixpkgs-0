From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.jcef: fix missing cef_server
Date: Mon, 22 Dec 2025 15:44:25 +0000
Message-ID: <470840.c3682626127@nixpkgs.nixlore.dev>
In-Reply-To: <470840@nixpkgs.nixlore.dev>
References: <470840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470840#issuecomment-3682626127
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the error log from CI:

```
2025-12-15T16:01:53.6495019Z error: Cannot build '/nix/store/d8za6y2szhz92sgdnvjrkgrgcxgfp9lq-jetbrains-jdk-17.0.15-b1381.drv'.
2025-12-15T16:01:53.6495931Z        Reason: builder failed with exit code 2.
2025-12-15T16:01:53.6500280Z        Output paths:
2025-12-15T16:01:53.6500646Z          /nix/store/7jjcc1s5x4lifj64bnr4hka821zm0jfa-jetbrains-jdk-17.0.15-b1381-debug
2025-12-15T16:01:53.6504159Z          /nix/store/lsxk8667n97vwyn644r7k96ixi63lnqp-jetbrains-jdk-17.0.15-b1381
2025-12-15T16:01:53.6504503Z        Last 25 log lines:
2025-12-15T16:01:53.6505162Z        > /build/source/src/hotspot/cpu/aarch64/assembler_aarch64.hpp:700:54: error: storing the address of local variable 'do_not_use' in '*this.Assembler::current' [-Werror=dangling-pointer=]
2025-12-15T16:01:53.6505870Z        >   700 |   void set_current(Instruction_aarch64* i) { current = i; }
2025-12-15T16:01:53.6506161Z        >       |                                              ~~~~~~~~^~~
2025-12-15T16:01:53.6506732Z        > /build/source/src/hotspot/cpu/aarch64/assembler_aarch64.hpp: In function 'void Assembler::sbfm(Register, Register, unsigned int, unsigned int)':
2025-12-15T16:01:53.6507597Z        > /build/source/src/hotspot/cpu/aarch64/assembler_aarch64.hpp:316:36: note: 'do_not_use' declared here
2025-12-15T16:01:53.6508140Z        >   316 | #define starti Instruction_aarch64 do_not_use(this); set_current(&do_not_use)
2025-12-15T16:01:53.6508478Z        >       |                                    ^~~~~~~~~~
2025-12-15T16:01:53.6509386Z        > /build/source/src/hotspot/cpu/aarch64/assembler_aarch64.hpp:857:5: note: in expansion of macro 'starti'
2025-12-15T16:01:53.6510003Z        > /nix/store/5728bdap49nsnk1c8zq96fqsm4b7ihj6-gnugrep-3.12/bin/grep: write error: Broken pipe
2025-12-15T16:01:53.6510405Z        >    ... (rest of output omitted)
2025-12-15T16:01:53.6510605Z        >
2025-12-15T16:01:53.6510953Z        > * All command lines available in /build/source/build/linux-aarch64-server-release/make-support/failure-logs.
2025-12-15T16:01:53.6511755Z        > === End of repeated output ===
2025-12-15T16:01:53.6511961Z        >
2025-12-15T16:01:53.6512118Z        > No indication of failed target found.
2025-12-15T16:01:53.6512373Z        > Hint: Try searching the build log for '] Error'.
2025-12-15T16:01:53.6512777Z        > Hint: See doc/building.html#troubleshooting for assistance.
2025-12-15T16:01:53.6513040Z        >
2025-12-15T16:01:53.6513225Z        > make[1]: *** [/build/source/make/Init.gmk:318: main] Error 2
2025-12-15T16:01:53.6513532Z        > make: *** [/build/source/make/Init.gmk:189: images] Error 2
2025-12-15T16:01:53.6513781Z        > + do_exit 2
2025-12-15T16:01:53.6513938Z        > + exit_code=2
2025-12-15T16:01:53.6514098Z        > + '[' 0 -eq 1 ']'
2025-12-15T16:01:53.6514269Z        > + '[' 0 -eq 1 ']'
2025-12-15T16:01:53.6514433Z        > + exit 2
2025-12-15T16:01:53.6514583Z        For full logs, run:
2025-12-15T16:01:53.6514922Z          nix log /nix/store/d8za6y2szhz92sgdnvjrkgrgcxgfp9lq-jetbrains-jdk-17.0.15-b1381.drv
```

jetbrains.jdk-17 is failing. This PR should fix it: https://github.com/NixOS/nixpkgs/pull/430439 😅
