From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeys-audio: 13.26 -> 13.27
Date: Sat, 03 Oct 2026 16:42:00 +0000
Message-ID: <569445.c5971193724@nixpkgs.nixlore.dev>
In-Reply-To: <569445@nixpkgs.nixlore.dev>
References: <569445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569445#issuecomment-5971193724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slimserver fails on branch `master` already due to a dependency:

```
error: Cannot build '/nix/store/xca6s9jzkzr50pbw0ncnz3csm27aj1jc-perl5.42.3-Image-Scale-0.14.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/33bgq15j5qic4m2qckvjx71ww7mvay5a-perl5.42.3-Image-Scale-0.14-devdoc
         /nix/store/dhxih63069vgndfjdv86kqpw0lg986c9-perl5.42.3-Image-Scale-0.14
       Last 25 log lines:
       >
       > Test Summary Report
       > -------------------
       > t/01use.t        (Wstat: 256 (exited 1) Tests: 1 Failed: 1)
       >   Failed test:  1
       >   Non-zero exit status: 1
       > t/bmp.t          (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
       >   Non-zero exit status: 2
       >   Parse errors: Bad plan.  You planned 30 tests but ran 0.
       > t/gif.t          (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
       >   Non-zero exit status: 2
       >   Parse errors: No plan found in TAP output
       > t/jpeg.t         (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
       >   Non-zero exit status: 2
       >   Parse errors: No plan found in TAP output
       > t/png.t          (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
       >   Non-zero exit status: 2
       >   Parse errors: No plan found in TAP output
       > t/stringify.t    (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
       >   Non-zero exit status: 2
       >   Parse errors: No plan found in TAP output
       > Files=9, Tests=1,  2 wallclock secs ( 0.04 usr  0.01 sys +  0.57 cusr  0.19 csys =  0.81 CPU)
       > Result: FAIL
       > Failed 6/9 test programs. 1/1 subtests failed.
       > make: *** [Makefile:1062: test_dynamic] Error 2
       For full logs, run:
         nix log /nix/store/xca6s9jzkzr50pbw0ncnz3csm27aj1jc-perl5.42.3-Image-Scale-0.14.drv
error: Cannot build '/nix/store/bkp0q6zprqqlgwa313r1wn3hqxwkrn2k-perl5.42.3-slimserver-9.1.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hl6ghjr3c1yggh5ps9gig8jl2l06kbby-perl5.42.3-slimserver-9.1.1
```
