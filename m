From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Wed, 04 Mar 2026 06:47:49 +0000
Message-ID: <461756.c3995653510@nixpkgs.nixlore.dev>
In-Reply-To: <461756@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#issuecomment-3995653510
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI 2.2.8 was released: [nim-lang.org/blog/2026/02/23/nim-228.html](https://nim-lang.org/blog/2026/02/23/nim-228.html)

Current active issue with this is it won't build due to:
```
CC: koch.nim
Hint:  [Link]
Hint: mm: orc; threads: on; opt: none (DEBUG BUILD, `-d:release` generates faster code)
70624 lines; 3.099s; 113.281MiB peakmem; proj: koch; out: /nix/var/nix/builds/nix-44862-3842090379/nim-2.2.8/koch [Succes
sX]
iteration: 1
bin/nim c  --skipUserCfg --skipParentCfg -d:nimKochBootstrap --nimcache:nimcache/r_macosx_arm64 --cpu:arm64 --os:MacOSX -
d:release -d:useGnuReadline -d:nativeStacktrace --parallelBuild:10 --noNimblePath --compileOnly compiler/nim.nim
Hint: used config file '/nix/var/nix/builds/nix-44862-3842090379/nim-2.2.8/config/nim.cfg' [Conf]
Hint: used config file '/nix/var/nix/builds/nix-44862-3842090379/nim-2.2.8/config/config.nims' [Conf]
Hint: used config file '/nix/var/nix/builds/nix-44862-3842090379/nim-2.2.8/compiler/nim.cfg' [Conf]
...............................
/nix/var/nix/builds/nix-44862-3842090379/nim-2.2.8/lib/system/excpt.nim(214, 14) Error: type mismatch
Expression: add(s, tempDlInfo.dli_fname)
  [1] s: string
  [2] tempDlInfo.dli_fname: cstring

Expected one of (first mismatch at [position]):
[1] proc add[T](s: var CellSeq[T]; c: T; t: PNimTypeV2)
[1] proc add[T](x: var seq[T]; y: openArray[T])
[1] proc add[T](x: var seq[T]; y: sink T)
[2] proc add(x: var string; y: char)
[2] proc add(x: var string; y: string)
```

UPDATE it's failing at the `koch boot`.
