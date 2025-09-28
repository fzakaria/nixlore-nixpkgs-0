From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 28 Sep 2025 15:04:35 +0000
Message-ID: <439258.r3276900707@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#pullrequestreview-3276900707
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding flags to the settings file, we should properly update the package db of GHC. This means setting `include-dirs`, `library-dirs` and in some cases `library-dirs-static`:

For example, this is `lib/ghc-9.8.4/lib/package.conf.d/rts-1.0.2.conf`:

```
library-dirs:
    ${pkgroot}/../lib/x86_64-linux-ghc-9.8.4/rts-1.0.2
    /nix/store/hnzqas16kwcvaj2j5wb4izxdh692f9vn-elfutils-0.193/lib
    /nix/store/z6bn6ri10cax3lnyc4hx628hgdvaxgf1-numactl-2.0.18/lib
    /nix/store/i6a553gjc2i4r4p54qk5mdy3ybsiydwk-libffi-3.5.1/lib

library-dirs-static:
    ${pkgroot}/../lib/x86_64-linux-ghc-9.8.4/rts-1.0.2
    /nix/store/hnzqas16kwcvaj2j5wb4izxdh692f9vn-elfutils-0.193/lib
    /nix/store/z6bn6ri10cax3lnyc4hx628hgdvaxgf1-numactl-2.0.18/lib
    /nix/store/i6a553gjc2i4r4p54qk5mdy3ybsiydwk-libffi-3.5.1/lib

dynamic-library-dirs:
    ${pkgroot}/../lib/x86_64-linux-ghc-9.8.4
    /nix/store/hnzqas16kwcvaj2j5wb4izxdh692f9vn-elfutils-0.193/lib
    /nix/store/z6bn6ri10cax3lnyc4hx628hgdvaxgf1-numactl-2.0.18/lib
    /nix/store/i6a553gjc2i4r4p54qk5mdy3ybsiydwk-libffi-3.5.1/lib
```

Also

* You forgot to add a bootstrap path for GHC 9.10.3
* 9.12.* and ghcHEAD can be built by chaining source built GHCs in between, so bootstrapping using e.g. ghc910 on power.
