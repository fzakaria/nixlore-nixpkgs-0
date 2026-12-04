From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgphoto2, mtools, passt, sane-backends: enable strictDeps
Date: Fri, 04 Dec 2026 19:55:49 +0000
Message-ID: <597400.r6195864640@nixpkgs.nixlore.dev>
In-Reply-To: <597400@nixpkgs.nixlore.dev>
References: <597400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597400#pullrequestreview-6195864640
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm

CA hashes of `libgphoto2`, `mtools` and `sane-backends` don't change

diff for passt seems trivial aswell
```diff
diff --recursive result-before-2/ result-after-2
Binary files result-before-2/bin/passt and result-after-2/bin/passt differ
Binary files result-before-2/bin/passt-repair and result-after-2/bin/passt-repair differ
Binary files result-before-2/bin/passt.avx2 and result-after-2/bin/passt.avx2 differ
Binary files result-before-2/bin/pasta and result-after-2/bin/pasta differ
Binary files result-before-2/bin/pasta.avx2 and result-after-2/bin/pasta.avx2 differ
Binary files result-before-2/bin/pesto and result-after-2/bin/pesto differ
Binary files result-before-2/bin/qrap and result-after-2/bin/qrap differ
```
```fish
$ for after in result-after-2/bin/*
      if test -L $after
          continue
      end
      set before (echo $after | sd after before)
      echo diff $before $after
      diff (xxd $before | psub) (xxd $after | psub)
      echo
  end
```
```diff
diff result-before-2/bin/passt result-after-2/bin/passt
55,56c55,56
< 00000360: 960c 5420 45df f2db c07a 7345 3e10 9d92  ..T E....zsE>...
< 00000370: 2166 91e2 2f6e 6978 2f73 746f 7265 2f37  !f../nix/store/7
---
> 00000360: 891a 17b5 119c 3fa5 c52f e3d0 ef37 c32b  ......?../...7.+
> 00000370: 42c5 f944 2f6e 6978 2f73 746f 7265 2f37  B..D/nix/store/7

diff result-before-2/bin/passt-repair result-after-2/bin/passt-repair
55,56c55,56
< 00000360: b6e0 d234 d8bf 3697 9503 e3ef a957 be71  ...4..6......W.q
< 00000370: 64f5 108d 2f6e 6978 2f73 746f 7265 2f37  d.../nix/store/7
---
> 00000360: 3857 b33b 2372 ee09 7619 beff 83e9 2ee4  8W.;#r..v.......
> 00000370: d7c4 acb7 2f6e 6978 2f73 746f 7265 2f37  ..../nix/store/7

diff result-before-2/bin/passt.avx2 result-after-2/bin/passt.avx2
55,56c55,56
< 00000360: 28e2 b9c4 ca96 7ad1 97f0 45b8 4139 104c  (.....z...E.A9.L
< 00000370: 0372 8b5e 2f6e 6978 2f73 746f 7265 2f37  .r.^/nix/store/7
---
> 00000360: 09ac 98ce af1a 3620 57a7 7fe0 70f1 c426  ......6 W...p..&
> 00000370: 718b a38d 2f6e 6978 2f73 746f 7265 2f37  q.../nix/store/7

diff result-before-2/bin/pesto result-after-2/bin/pesto
55,56c55,56
< 00000360: 7b46 26e6 8507 769f 4928 1144 bbaa 611c  {F&...v.I(.D..a.
< 00000370: 81e6 10dd 2f6e 6978 2f73 746f 7265 2f37  ..../nix/store/7
---
> 00000360: 5488 ad90 8e2f 5529 acd2 3706 35a6 5e73  T..../U)..7.5.^s
> 00000370: 0e1e d387 2f6e 6978 2f73 746f 7265 2f37  ..../nix/store/7

diff result-before-2/bin/qrap result-after-2/bin/qrap
55,56c55,56
< 00000360: 0ed2 9160 5555 fd81 8d62 9291 b44f 6f92  ...`UU...b...Oo.
< 00000370: c7ab 6d66 2f6e 6978 2f73 746f 7265 2f37  ..mf/nix/store/7
---
> 00000360: bfee 9cbc 8066 eb32 9bfb 4017 5ccc 82fa  .....f.2..@.\...
> 00000370: 47a9 065a 2f6e 6978 2f73 746f 7265 2f37  G..Z/nix/store/7
```
i mean i don't really know what that change does, but its only a few bytes in each binary, so it can't be that bad, right?

Reviewed-by: quantenzitrone <quantenzitrone@users.noreply.github.com>
