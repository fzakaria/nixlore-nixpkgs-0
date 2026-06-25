From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.8.7 -> 3.8.8
Date: Thu, 25 Jun 2026 13:50:32 +0000
Message-ID: <534686.r4571557447@nixpkgs.nixlore.dev>
In-Reply-To: <534686@nixpkgs.nixlore.dev>
References: <534686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534686#pullrequestreview-4571557447
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine. changelogs look good. built `libarchive` and `libarchive.tests` on x86_64-linux, and `libarchive` and `libarchive.tests.cmake` on aarch64-linux. nothing broke.

we're not sure what exactly r-ryantm has failed on since it just says "a test did not pass", and all of them passed locally for us on ef24f13fc07c44bf13a0cd16f61aabdb166bddcc. ofborg failed in some perl dependencies which do fail locally (e.g. error: Cannot build '/nix/store/xh0dxy77xsc5mjlv0ff78jdfby0jggil-perl5.42.0-Test2-Harness-1.000161.drv'.) but don't seem to be related to anything in `libarchive.tests` at all?

```
$ nix-build -A libarchive -A libarchive.tests --system x86_64-linux
/nix/store/j793hax8xdb9pbmx629n6nzrvqvvqag2-libarchive-3.8.8
/nix/store/zl5n2q0dl7mbr0x6gmaqwclnsrv1kw2d-cmake-4.1.2
/nix/store/08pbylxp35150wl1ksynkkiq9zylclc9-nix-2.34.7
/nix/store/6wn706bg9kk6xdd9hb4hdlfc0xvv0bz4-check-pkg-config-libarchive
/nix/store/99m3nk8mksd8mj0brimjf9b3z3z47ywy-samba-4.23.8
$ nix-build -A libarchive -A libarchive.tests.cmake --system aarch64-linux
/nix/store/jj08991pxlxc7d2a4g3a0p5vyi0gy1yk-libarchive-3.8.8
/nix/store/q72yhjkdkv3hk8x9rsn0mna1lyrng89l-cmake-4.1.2
```

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
