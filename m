From: "ja14000" <ja14000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils: build failure
Date: Wed, 11 Feb 2026 14:20:04 +0000
Message-ID: <488689.c3884735584@nixpkgs.nixlore.dev>
In-Reply-To: <488689@nixpkgs.nixlore.dev>
References: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689#issuecomment-3884735584
X-GitHub-Login: ja14000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@what-the-functor](https://github.com/what-the-functor) that doesn't work for me:
> 
> ```
> error: Cannot build '/nix/store/3zg903cay6f2gws5aadpyxs7v107kx7k-inetutils-2.6.drv'.
>        Reason: builder failed with exit code 2.
>        Output paths:
>          /nix/store/ykijd52iaq5qx06hqm91sswahwgal1rx-inetutils-2.6
>          /nix/store/zw7pj12mdszcpgqryc93hjm1wbzmbgnl-inetutils-2.6-apparmor
>        Last 25 log lines:
>        > ============================================================================
>        > Testsuite summary for GNU inetutils 2.6
>        > ============================================================================
>        > # TOTAL: 12
>        > # PASS:  10
>        > # SKIP:  1
>        > # XFAIL: 0
>        > # FAIL:  1
>        > # XPASS: 0
>        > # ERROR: 0
>        > ============================================================================
>        > See tests/test-suite.log
>        > Please report to bug-inetutils@gnu.org
>        > ============================================================================
>        > make[5]: *** [Makefile:2569: test-suite.log] Error 1
>        > make[5]: Leaving directory '/nix/var/nix/builds/nix-21984-1823585555/inetutils-2.6/tests'
>        > make[4]: *** [Makefile:2677: check-TESTS] Error 2
>        > make[4]: Leaving directory '/nix/var/nix/builds/nix-21984-1823585555/inetutils-2.6/tests'
>        > make[3]: *** [Makefile:2869: check-am] Error 2
>        > make[3]: Leaving directory '/nix/var/nix/builds/nix-21984-1823585555/inetutils-2.6/tests'
>        > make[2]: *** [Makefile:2872: check] Error 2
>        > make[2]: Leaving directory '/nix/var/nix/builds/nix-21984-1823585555/inetutils-2.6/tests'
>        > make[1]: *** [Makefile:2220: check-recursive] Error 1
>        > make[1]: Leaving directory '/nix/var/nix/builds/nix-21984-1823585555/inetutils-2.6'
>        > make: *** [Makefile:2519: check] Error 2
>        For full logs, run:
>          nix log /nix/store/3zg903cay6f2gws5aadpyxs7v107kx7k-inetutils-2.6.drv
> ```

Works for me when I wrap it as a module like this:
`overlays/inet-utils.nix`
```
{ ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      inetutils = prev.inetutils.overrideAttrs (oldAttrs: rec {
        version = "2.6";
        src = prev.fetchurl {
          url = "mirror://gnu/inetutils/inetutils-${version}.tar.xz";
          hash = "sha256-aL7b/q9z99hr4qfZm8+9QJPYKfUncIk5Ga4XTAsjV8o=";
        };
      });
    })
  ];
}
```

then import `inet-utils.nix` into your configuration.
```
 imports = [
    ./overlays/inet-utils.nix
  ]
```
