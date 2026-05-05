From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jitterentropy: 3.6.3 -> 3.7.0; jitterentropy-rngd: 1.2.8 -> 1.3.1
Date: Tue, 05 May 2026 08:47:02 +0000
Message-ID: <516780.c4377771219@nixpkgs.nixlore.dev>
In-Reply-To: <516780@nixpkgs.nixlore.dev>
References: <516780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516780#issuecomment-4377771219
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516780`
Commit: `d185a52ae9b7ea519d0af1de4969d979a15830b1`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- rng-tools

  :white_check_mark: 9 packages built:

- botanEsdm
- botanEsdm.bin
- botanEsdm.dev
- botanEsdm.doc
- botanEsdm.man
- esdm
- jitterentropy
- jitterentropy-rngd
- jitterentropy.dev

---

Error logs: `x86_64-linux`

rng-tools
<pre>rngd_jitter.c:97:32: error: invalid use of undefined type &#x27;struct jent_notime_ctx&#x27;
   97 |         pthread_join(thread_ctx-&gt;notime_thread_id, NULL);
      |                                ^~
rngd_jitter.c:98:41: error: invalid use of undefined type &#x27;struct jent_notime_ctx&#x27;
   98 |         pthread_attr_destroy(&amp;thread_ctx-&gt;notime_pthread_attr);
      |                                         ^~
rngd_jitter.c: At top level:
rngd_jitter.c:122:30: error: initialization of &#x27;int (*)(void *, int (*)(void *), void *)&#x27; from incompatible pointer type &#x27;int (*)(void *, void * (*)(void *), void *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  122 |         .jent_notime_start = rngd_notime_start,
      |                              ^~~~~~~~~~~~~~~~~
rngd_jitter.c:122:30: note: (near initialization for &#x27;rngd_notime_thread_builtin.jent_notime_start&#x27;)
rngd_jitter.c:44:12: note: &#x27;rngd_notime_start&#x27; declared here
   44 | static int rngd_notime_start(void *ctx,
      |            ^~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:877: rngd-rngd_jitter.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:1035: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:510: all] Error 2</pre>
