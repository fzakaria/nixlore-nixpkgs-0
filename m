From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: interrupt test fails on x86_64-linux some of the time
Date: Mon, 01 Sep 2025 21:06:09 +0000
Message-ID: <439193.c3243254866@nixpkgs.nixlore.dev>
In-Reply-To: <439193@nixpkgs.nixlore.dev>
References: <439193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439193#issuecomment-3243254866
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to conflict with something merged earlier. Unfortunately I keep seeing failures on `tmpfs` with this (amended for conflicts) patch against `staging`:

```
       > -interrupt-compat expected-fail
       > +interrupt-compat unexpected-ok
       >  exit status 0
       > Failed tests: cmd-interrupt
       > *** Error code 1

       For full logs, run:
         nix log /nix/store/c9inx3da15w9r26r40ca87pwvb5rbp3p-bmake-20250804.drv
```

I suspect that `env.BROKEN_TESTS` might not have an effect. I think build log is supposed to have some entry from `unit-tests/Makefile`:

```
# Some tests just do not work on some platforms or environments
# so allow for some filtering.
.if !empty(BROKEN_TESTS)
.warning Skipping broken tests: ${BROKEN_TESTS:O:u}
TESTS:= ${TESTS:${BROKEN_TESTS:S,^,N,:ts:}}
.endif
```

But I don't see the `.warning` locally in the failed build logs. It should contain at least a few tests.
