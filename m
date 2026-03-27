From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mppenc: init at 1.16
Date: Fri, 27 Mar 2026 22:18:32 +0000
Message-ID: <503190.r4023968361@nixpkgs.nixlore.dev>
In-Reply-To: <503190@nixpkgs.nixlore.dev>
References: <503190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503190#pullrequestreview-4023968361
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does not seems to work.
```
[nix-shell:~/repos/nixpkgs]$ /nix/store/ai63wrjrxfbl55rvv9j390qn8ywa5xl6-mppenc-1.16/bin/mppenc test.wav
MPC Encoder  1.16  --Stable--   (C) 1999-2006 Buschmann/Klemm/Piecha/MDT
Segmentation fault         (core dumped) /nix/store/ai63wrjrxfbl55rvv9j390qn8ywa5xl6-mppenc-1.16/bin/mppenc test.wav

[nix-shell:~/repos/nixpkgs]$ valgrind -- !!
valgrind -- /nix/store/ai63wrjrxfbl55rvv9j390qn8ywa5xl6-mppenc-1.16/bin/mppenc test.wav
==1035328== Memcheck, a memory error detector
==1035328== Copyright (C) 2002-2024, and GNU GPL'd, by Julian Seward et al.
==1035328== Using Valgrind-3.26.0 and LibVEX; rerun with -h for copyright info
==1035328== Command: /nix/store/ai63wrjrxfbl55rvv9j390qn8ywa5xl6-mppenc-1.16/bin/mppenc test.wav
==1035328== 
MPC Encoder  1.16  --Stable--   (C) 1999-2006 Buschmann/Klemm/Piecha/MDT
==1035328== 
==1035328== Process terminating with default action of signal 11 (SIGSEGV): dumping core
==1035328==  Bad permissions for mapped region at address 0x4031700
==1035328==    at 0x400ED5F: Init_FastMath (in /nix/store/ai63wrjrxfbl55rvv9j390qn8ywa5xl6-mppenc-1.16/bin/mppenc)
==1035328==    by 0x4004671: main (in /nix/store/ai63wrjrxfbl55rvv9j390qn8ywa5xl6-mppenc-1.16/bin/mppenc)
==1035328== 
==1035328== HEAP SUMMARY:
==1035328==     in use at exit: 0 bytes in 0 blocks
==1035328==   total heap usage: 0 allocs, 0 frees, 0 bytes allocated
==1035328== 
==1035328== All heap blocks were freed -- no leaks are possible
==1035328== 
==1035328== For lists of detected and suppressed errors, rerun with: -s
==1035328== ERROR SUMMARY: 0 errors from 0 contexts (suppressed: 0 from 0)
Segmentation fault         (core dumped) valgrind -- /nix/store/ai63wrjrxfbl55rvv9j390qn8ywa5xl6-mppenc-1.16/bin/mppenc test.wav
```
