From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc enable-default-pie change breaks at least one exotic cross system
Date: Wed, 15 Oct 2025 08:17:12 +0000
Message-ID: <450146.c3405132252@nixpkgs.nixlore.dev>
In-Reply-To: <450146@nixpkgs.nixlore.dev>
References: <450146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450146#issuecomment-3405132252
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change also breaks MIPS embedded (such as `pkgsCross.mips64-embedded`).
```
/build/build/./gcc/xgcc -B/build/build/./gcc/  -xc -nostdinc /dev/null -S -o /dev/null -fself-test=../../gcc-14.3.0/gcc/testsuite/selftests
cc1: error: position-independent code requires '-mabicalls'
make[2]: *** [../../gcc-14.3.0/gcc/c/Make-lang.in:153: s-selftest-c] Error 1
```
