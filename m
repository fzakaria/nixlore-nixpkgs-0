From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] navidrome: 0.64.0 -> 0.64.2
Date: Mon, 05 Oct 2026 15:16:40 +0000
Message-ID: <568395.r5416752125@nixpkgs.nixlore.dev>
In-Reply-To: <568395@nixpkgs.nixlore.dev>
References: <568395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568395#pullrequestreview-5416752125
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@tebriel after rebuilding a couple of times with 0.64.2 on master I sometimes got a failed build:

```
error: Cannot build '/nix/store/sck94pc421dvb9zn83awmsq2z6x46n3y-navidrome-0.64.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/szya4c4lsyj0pxam4gr3kqa9jr5ph510-navidrome-0.64.2
       Last 25 log lines:
       >     github.com/navidrome/navidrome/core/auth.CreateExpiringPublicToken({0x3232969138b0?, 0x482c2e?, 0x0?}, {{0x10b9122, 0x2}, {0x0, 0x0}, {0x0, 0x0, 0x0}, ...})
       >       /build/source/core/auth/auth.go:74 +0xbb
       >     github.com/navidrome/navidrome/server/public.encodeMediafileShare({{0x10bbd94, 0x6}, {0x0, 0x0}, {0x0, 0x0}, {0x0, 0x0}, 0x0, 0x0, ...}, ...)
       >      /build/source/server/public/handle_shares.go:123 +0x114
       >     github.com/navidrome/navidrome/server/public.(*Router).mapShareToM3U(_, _, {{0x10bbd94, 0x6}, {0x0, 0x0}, {0x0, 0x0}, {0x0, 0x0}, ...})
       >             /build/source/server/public/handle_shares.go:94 +0x197
       >     github.com/navidrome/navidrome/server/public.(*Router).handleM3U(0x323296afe310, {0x1d59f78, 0x323296bba200}, 0x323296cb6b40)
       >        /build/source/server/public/handle_shares.go:60 +0x205
       >     github.com/navidrome/navidrome/server/public.init.func4.2({0x10bbd94?, 0x323296d80001?})
       >             /build/source/server/public/handle_shares_test.go:29 +0x133
       >     github.com/navidrome/navidrome/server/public.init.func4.3()
       >             /build/source/server/public/handle_shares_test.go:38 +0x171
       > ------------------------------
       > •••••••••••••••••••••••••••••••••
       >
       > Summarizing 1 Failure:
       >   [PANICKED!] handleM3U [It] sets the M3U content type
       >   /nix/store/pn86sk63a2lpmwx16vj4s5871slkyzfw-go-1.27.1/share/go/src/runtime/panic.go:336
       >
       > Ran 34 of 34 Specs in 0.004 seconds
       > FAIL! -- 33 Passed | 1 Failed | 0 Pending | 0 Skipped
       > --- FAIL: TestPublicEndpoints (0.01s)
       > FAIL
       > FAIL  github.com/navidrome/navidrome/server/public    0.028s
       > FAIL
       For full logs, run:
         nix log /nix/store/sck94pc421dvb9zn83awmsq2z6x46n3y-navidrome-0.64.2.drv
error: Cannot build '/nix/store/4081v778k98cv5fq5xlmp5bqbnsvl33j-unit-navidrome.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cmbn61shn6cdcf39vky3nqpdn3jn0k9n-unit-navidrome.service
error: Cannot build '/nix/store/dlar1gd9mvv749a3pbqibbfkascy1q9w-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yl51f0aj4sf57hr5qbpp458spqlcvdbb-system-units
error: Cannot build '/nix/store/sh07ipvvg24hmw0d6ai9cw91fgq0zwsg-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rr7fbwy0ifa2k78fvmfiypmf8qwszs9b-etc
error: Cannot build '/nix/store/pdpj4wlai1n62kgsr5893z67zavq8xqv-nixos-system-emilia-26.05.20261004.0d9e9b8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q7zbp0g9386h77mj322f29j50jfg1acw-nixos-system-emilia-26.05.20261004.0d9e9b8
```

maybe we should check before backporting. There seems to be an upstream test issue and it is not deterministic, so it randomly fails.
