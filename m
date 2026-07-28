From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsr: modernize
Date: Tue, 28 Jul 2026 20:17:25 +0000
Message-ID: <546277.r4801466055@nixpkgs.nixlore.dev>
In-Reply-To: <546277@nixpkgs.nixlore.dev>
References: <546277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546277#pullrequestreview-4801466055
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This only had a tiny symbol change
```
--- result-head
+++ result-pr
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 53        	Blocks: 0          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-07-28 20:15:05.931435495 +0000
│ +Modify: 2026-07-28 20:16:07.648546921 +0000
│   --- result-local/bin
├── +++ result-remote/bin
│ │   --- result-local/bin/lsr
│ ├── +++ result-remote/bin/lsr
│ │ ├── readelf --wide --symbols {}
│ │ │ @@ -477,15 +477,15 @@
│ │ │     473: 000000000100ac24     2 OBJECT  LOCAL  DEFAULT    1 __anon_32293
│ │ │     474: 0000000001045530  2022 FUNC    LOCAL  DEFAULT    4 main.printShortEntry__anon_24833
│ │ │     475: 000000000100f7e0     8 OBJECT  LOCAL  DEFAULT    1 __anon_24733
│ │ │     476: 0000000001045d20   474 FUNC    LOCAL  DEFAULT    4 main.printShortOnePerLine__anon_24780
│ │ │     477: 000000000100fdc1     3 OBJECT  LOCAL  DEFAULT    1 __anon_24754
│ │ │     478: 0000000001009ec8    32 OBJECT  LOCAL  DEFAULT    1 __anon_24982
│ │ │     479: 0000000001009ee8    32 OBJECT  LOCAL  DEFAULT    1 __anon_25004
│ │ │ +   480: 000000000100f97c     2 OBJECT  LOCAL  DEFAULT    1 __anon_1362
│ │ │ -   480: 000000000100f97c     2 OBJECT  LOCAL  DEFAULT    1 __anon_1364
│ │ │     481: 000000000100f97b     3 OBJECT  LOCAL  DEFAULT    1 __anon_25026
│ │ │     482: 000000000100ee78     4 OBJECT  LOCAL  DEFAULT    1 __anon_23692
│ │ │     483: 000000000104f390   450 FUNC    LOCAL  DEFAULT    4 main.parseArgBool
│ │ │     484: 000000000100ef7e     5 OBJECT  LOCAL  DEFAULT    1 __anon_23705
│ │ │     485: 000000000100ee71    11 OBJECT  LOCAL  DEFAULT    1 __anon_23709
│ │ │     486: 000000000100e657    24 OBJECT  LOCAL  DEFAULT    1 __anon_23713
│ │ │     487: 000000000100e88f     6 OBJECT  LOCAL  DEFAULT    1 __anon_23717
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -1251,15 +1251,15 @@
│ │ │  __anon_32293
│ │ │  main.printShortEntry__anon_24833
│ │ │  __anon_24733
│ │ │  main.printShortOnePerLine__anon_24780
│ │ │  __anon_24754
│ │ │  __anon_24982
│ │ │  __anon_25004
│ │ │ +__anon_1362
│ │ │ -__anon_1364
│ │ │  __anon_25026
│ │ │  __anon_23692
│ │ │  main.parseArgBool
│ │ │  __anon_23705
│ │ │  __anon_23709
│ │ │  __anon_23713
│ │ │  __anon_23717
│ │ ├── readelf --wide --decompress --hex-dump=.strtab {}
│ │ │ @@ -1145,15 +1145,15 @@
│ │ │    0x00004760 456e7472 795f5f61 6e6f6e5f 32343833 Entry__anon_2483
│ │ │    0x00004770 33005f5f 616e6f6e 5f323437 3333006d 3.__anon_24733.m
│ │ │    0x00004780 61696e2e 7072696e 7453686f 72744f6e ain.printShortOn
│ │ │    0x00004790 65506572 4c696e65 5f5f616e 6f6e5f32 ePerLine__anon_2
│ │ │    0x000047a0 34373830 005f5f61 6e6f6e5f 32343735 4780.__anon_2475
│ │ │    0x000047b0 34005f5f 616e6f6e 5f323439 3832005f 4.__anon_24982._
│ │ │    0x000047c0 5f616e6f 6e5f3235 30303400 5f5f616e _anon_25004.__an
│ │ │ +  0x000047d0 6f6e5f31 33363200 5f5f616e 6f6e5f32 on_1362.__anon_2
│ │ │ -  0x000047d0 6f6e5f31 33363400 5f5f616e 6f6e5f32 on_1364.__anon_2
│ │ │    0x000047e0 35303236 005f5f61 6e6f6e5f 32333639 5026.__anon_2369
│ │ │    0x000047f0 32006d61 696e2e70 61727365 41726742 2.main.parseArgB
│ │ │    0x00004800 6f6f6c00 5f5f616e 6f6e5f32 33373035 ool.__anon_23705
│ │ │    0x00004810 005f5f61 6e6f6e5f 32333730 39005f5f .__anon_23709.__
│ │ │    0x00004820 616e6f6e 5f323337 3133005f 5f616e6f anon_23713.__ano
│ │ │    0x00004830 6e5f3233 37313700 5f5f616e 6f6e5f32 n_23717.__anon_2
│ │ │    0x00004840 35323734 005f5f61 6e6f6e5f 32353233 5274.__anon_2523
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
