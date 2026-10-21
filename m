From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] php: 8.2.34 -> 8.2.35, 8.3.35 -> 8.3.36, 8.4.26 -> 8.4.27, 8.5.11 -> 8.5.12
Date: Wed, 21 Oct 2026 22:31:41 +0000
Message-ID: <576865.c6327997957@nixpkgs.nixlore.dev>
In-Reply-To: <576865@nixpkgs.nixlore.dev>
References: <576865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576865#issuecomment-6327997957
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be hitting a test failure of the fileinfo extension:

```
error: Cannot build '/nix/store/7r4n0vfjskbmcfnpxcbfm2dcxkwj9v7b-php-fileinfo-8.5.12.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/78y8xymnmj527m6ywrqv9ldhhxzq5lzy-php-fileinfo-8.5.12
         /nix/store/bwvfn29di8brhy474p6nhr3f6fb0klvr-php-fileinfo-8.5.12-dev
       Last 25 log lines:
       > =====================================================================
       > TIME END 2026-10-21 22:18:49
       >
       > =====================================================================
       > TEST RESULT SUMMARY
       > ---------------------------------------------------------------------
       > Exts skipped    :     0
       > Exts tested     :    15
       > ---------------------------------------------------------------------
       >
       > Number of tests :    64                59
       > Tests skipped   :     5 (  7.8%) --------
       > Tests warned    :     0 (  0.0%) (  0.0%)
       > Tests failed    :     1 (  1.6%) (  1.7%)
       > Tests passed    :    58 ( 90.6%) ( 98.3%)
       > ---------------------------------------------------------------------
       > Time taken      : 2.522 seconds
       > =====================================================================
       >
       > =====================================================================
       > FAILED TEST SUMMARY
       > ---------------------------------------------------------------------
       > Bug #68996 (Invalid free of CG(interned_empty_string)) [tests/bug68996.phpt]
       > =====================================================================
       > make: *** [Makefile:133: test] Error 1
       For full logs, run:
         nix log /nix/store/7r4n0vfjskbmcfnpxcbfm2dcxkwj9v7b-php-fileinfo-8.5.12.drv
```

`x86_64-linux`

It's only on php 8.5, the other versions build just fine.
And only happens on my machine, it built fine on a GitHub Actions runner. Perhaps a flaky test?
