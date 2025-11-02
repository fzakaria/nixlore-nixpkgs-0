From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build for musl
Date: Sun, 02 Nov 2025 22:10:33 +0000
Message-ID: <457908.c3478414357@nixpkgs.nixlore.dev>
In-Reply-To: <457908@nixpkgs.nixlore.dev>
References: <457908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457908#issuecomment-3478414357
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
valgrind> getdents_filter.c:17:5: error: unknown type name ‘ino64_t’; did you mean ‘int64_t’?
valgrind>    17 |     ino64_t  d_ino;
valgrind>       |     ^~~~~~~
valgrind>       |     int64_t
valgrind> getdents_filter.c:18:5: error: unknown type name ‘off64_t’; did you mean ‘off_t’?
valgrind>    18 |     off64_t  d_off;
valgrind>       |     ^~~~~~~
valgrind>       |     off_t
valgrind> make[5]: *** [Makefile:920: getdents_filter.o] Error 1
valgrind> make[5]: *** Waiting for unfinished jobs....
```
i can repro the build error without this, and the patch looks reasonable enough to mitigate it. Building that one too rn, will merge once its done.
