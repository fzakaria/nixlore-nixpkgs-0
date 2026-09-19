From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] glibc: 2.42-84 -> 2.44-25
Date: Sat, 19 Sep 2026 18:24:26 +0000
Message-ID: <557451.c5744322146@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451#issuecomment-5744322146
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note on regressions: last Hydra eval with binaries had [277 regressions](https://hydra.nixos.org/eval/1829305?full=1&compare=1828452#tabs-now-fail).
I did some fixes after that that likely reduced the number by quite a lot, most notably fixing `electron_42` and `linux_6_1`.

IMHO the rest can be done on staging or the next ZHF.
Short of a few leaf-packages this affects two ecosystems:

* Swift, but we're on a very old version on Linux it seems (5.10 vs. 6.4), cc @Samasaur1 @stephank 
* Julia, both 1.11 and 1.12 seems broken, cc @NickCao @joshniemela @thomasjm @taranarmo 

---

@vcunat cool! I guess if this doesn't reveal no major blockers, we should also look into aarch64? Once this is done, I don't see anything blocking this.

Re. tunables.conf: this isn't read directly, but from ld.so.cache which we've hardcoded to be `PREFIX "/etc/ld.so.cache`, so this issue doesn't apply to us.
