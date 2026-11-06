From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-cpp: 1.12.0 -> 1.12.2
Date: Fri, 06 Nov 2026 15:28:29 +0000
Message-ID: <578484.r5802451462@nixpkgs.nixlore.dev>
In-Reply-To: <578484@nixpkgs.nixlore.dev>
References: <578484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578484#pullrequestreview-5802451462
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package could use a refactor in 27.05 to add the remaining codecs and fix the disabled tests. For now, this works well to satisfy the incoming ZHF and unblock work on the two dependent packages. (which also fail because of their own GCC issues, it seems)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578484`
Commit: `dd010d2d69ea51d9a873589838108454b979a488`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- libserdes
- kcat

  ✅ 1 package built:

- avro-cpp

---

libserdes
<pre>      |         ^~~~~~~~~~~~~~
gcc -MD -MP -I/nix/store/3jr97prv88qzjvan6j3yjijrivc00d4g-libserdes-8.1.0-dev/include -g -O2 -fPIC -Wall -Wsign-compare -Wfloat-equal -Wpointer-arith -Wcast-align  -c tinycthread.c -o tinycthread.o
In file included from tinycthread.c:25:
tinycthread.h:467:21: error: conflicting types for &#x27;pthread_once_t&#x27;; have &#x27;__once_flag&#x27;
  467 |   #define once_flag pthread_once_t
      |                     ^~~~~~~~~~~~~~
In file included from /nix/store/3zlgjcfm8j3nscrldjv8izxciybg0nh3-glibc-2.44-57-dev/include/pthread.h:26,
                 from tinycthread.h:86:
/nix/store/3zlgjcfm8j3nscrldjv8izxciybg0nh3-glibc-2.44-57-dev/include/bits/pthreadtypes.h:53:30: note: previous declaration of &#x27;pthread_once_t&#x27; with type &#x27;pthread_once_t&#x27; {aka &#x27;int&#x27;}
   53 | typedef int __ONCE_ALIGNMENT pthread_once_t;
      |                              ^~~~~~~~~~~~~~
tinycthread.h:479:32: error: conflicting types for &#x27;pthread_once&#x27;; have &#x27;void(int *, void (*)(void))&#x27;
  479 |   #define call_once(flag,func) pthread_once(flag,func)
      |                                ^~~~~~~~~~~~
/nix/store/3zlgjcfm8j3nscrldjv8izxciybg0nh3-glibc-2.44-57-dev/include/pthread.h:509:12: note: previous declaration of &#x27;pthread_once&#x27; with type &#x27;int(pthread_once_t *, void (*)(void))&#x27; {aka &#x27;int(int *, void (*)(void))&#x27;}
  509 | extern int pthread_once (pthread_once_t *__once_control,
      |            ^~~~~~~~~~~~
make[1]: *** [../mklove/Makefile.base:97: tinycthread.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:23: libs] Error 2</pre>
