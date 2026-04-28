From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] staging-nixos merge for 2026-04-27
Date: Tue, 28 Apr 2026 05:48:45 +0000
Message-ID: <514238.c4332675036@nixpkgs.nixlore.dev>
In-Reply-To: <514238@nixpkgs.nixlore.dev>
References: <514238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514238#issuecomment-4332675036
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted the libblake3 bump because it was blocking the staging-nixos merge, it caused a rebuild of nix that then caused a nix test failure that only occurs on GHA. Opened https://github.com/NixOS/nixpkgs/pull/514319 as a replacement.

```
       Last 25 log lines:
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/1 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/2
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/2 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/3
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/3 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/4
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/4 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/5
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/5 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/6
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/6 (0 ms)
       > [ RUN      ] NarTest/InvalidNarTest.throwsErrorMessage/7
       > [       OK ] NarTest/InvalidNarTest.throwsErrorMessage/7 (0 ms)
       > [----------] 8 tests from NarTest/InvalidNarTest (1 ms total)
       >
       > [----------] Global test environment tear-down
       > [==========] 690 tests from 131 test suites ran. (4614 ms total)
       > [  PASSED  ] 689 tests.
       > [  FAILED  ] 1 test, listed below:
       > [  FAILED  ] fchmodatTryNoFollow.fallbackWithoutProc
       >
       >  1 FAILED TEST
       >   YOU HAVE 1 DISABLED TEST
       >
       > 
       For full logs, run:
         nix log /nix/store/vpgspqman2pqf1fr5c98s6qys8128viq-nix-util-tests-run.drv

```
