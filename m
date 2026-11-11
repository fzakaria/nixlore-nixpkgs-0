From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c: 1.12.1 -> 1.12.2
Date: Wed, 11 Nov 2026 10:26:13 +0000
Message-ID: <584818.c6793354877@nixpkgs.nixlore.dev>
In-Reply-To: <584818@nixpkgs.nixlore.dev>
References: <584818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584818#issuecomment-6793354877
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584818`
Commit: `eb3cb9b9698494301819e1597899ba97948188ef`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- kcat
- libserdes

  ✅ 1 package built:

- avro-c

---

libserdes
<pre>      |         ^~~~~~~~~~~~~~
gcc -MD -MP -I/nix/store/fvwcpbrwggwg2vv9fil3kf54rbkzwjwn-libserdes-8.3.0-dev/include -g -O2 -fPIC -Wall -Wsign-compare -Wfloat-equal -Wpointer-arith -Wcast-align  -c tinycthread.c -o tinycthread.o
In file included from tinycthread.c:25:
tinycthread.h:467:21: error: conflicting types for &#x27;pthread_once_t&#x27;; have &#x27;__once_flag&#x27;
  467 |   #define once_flag pthread_once_t
      |                     ^~~~~~~~~~~~~~
In file included from /nix/store/2f69qaci676cq5kr8svry3gbf6i6iqzi-glibc-2.44-57-dev/include/pthread.h:26,
                 from tinycthread.h:86:
/nix/store/2f69qaci676cq5kr8svry3gbf6i6iqzi-glibc-2.44-57-dev/include/bits/pthreadtypes.h:53:30: note: previous declaration of &#x27;pthread_once_t&#x27; with type &#x27;pthread_once_t&#x27; {aka &#x27;int&#x27;}
   53 | typedef int __ONCE_ALIGNMENT pthread_once_t;
      |                              ^~~~~~~~~~~~~~
tinycthread.h:479:32: error: conflicting types for &#x27;pthread_once&#x27;; have &#x27;void(int *, void (*)(void))&#x27;
  479 |   #define call_once(flag,func) pthread_once(flag,func)
      |                                ^~~~~~~~~~~~
/nix/store/2f69qaci676cq5kr8svry3gbf6i6iqzi-glibc-2.44-57-dev/include/pthread.h:509:12: note: previous declaration of &#x27;pthread_once&#x27; with type &#x27;int(pthread_once_t *, void (*)(void))&#x27; {aka &#x27;int(int *, void (*)(void))&#x27;}
  509 | extern int pthread_once (pthread_once_t *__once_control,
      |            ^~~~~~~~~~~~
make[1]: *** [../mklove/Makefile.base:97: tinycthread.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:23: libs] Error 2</pre>
