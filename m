From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: sigsuspend autoconf probe fails in new darwin stdenv sandbox
Date: Sun, 26 Apr 2026 06:27:50 +0000
Message-ID: <513543.c4321426237@nixpkgs.nixlore.dev>
In-Reply-To: <513543@nixpkgs.nixlore.dev>
References: <513543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513543#issuecomment-4321426237
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy was right and I was wrong about the cause. Sorry for the noise. I should have checked the rebuild label on #508474 before publishing, and I should have done the controlled A/B before theorizing about sandboxes.

I went back and ran the experiment I should have run the first time. The actual culprit is #504506 (`autoconf: 2.72 -> 2.73`), which landed in unstable via the staging-next merge #507470 on April 22, right when the breakage showed up. The failure is entirely compile-time, not runtime. The `AC_RUN_IFELSE` test program never actually runs; my "sandbox signal delivery" theory was nonsense.

## What's actually happening

Autoconf 2.73 added `_AC_PROG_CC_STDC_EDITION` (commit `653956f4`, "AC_PROG_CC now tries C23 too"). It iterates `[23, 11, 99, 89]` and picks `-std=gnu23` whenever the compiler accepts it. The NEWS entry for that release calls out exactly the relevant breakage:

> *** AC_PROG_CC now prefers C23 if available.
>   C23 has removed old-style (K&R) function definitions/declarations.
>   Old-style functions should be updated to use prototypes.

zsh's nixpkgs derivation puts `autoreconfHook` in `nativeBuildInputs`, so `configure` is regenerated on every build with whatever autoconf is currently in the tree. Bumping autoconf rebuilds zsh even though autoconf isn't a runtime dep -- which is also the answer to "why did so much rebuild on my machines?" After the bump, zsh's regenerated configure compiles the `zsh_cv_sys_sigsuspend` test with `-std=gnu23`.

The test program (zsh-5.9 `configure.ac:2336-2362`) contains a K&R-style parameter declaration:
```c
void handler(sig)
    int sig;
{if(sig==SIGCHLD) child=1;}
```
Apple Clang 21 hard-errors on that under `-std=gnu23`. Straight from `config.log` of a fresh autoreconf'd build:
```
configure:14178: gcc -std=gnu23 -o conftest [...]
conftest.c:267:14: error: unknown type name 'sig'
  267 | void handler(sig)
1 warning and 3 errors generated.
configure:14181: $? = 1
configure: program exited with status 1
```
`AC_RUN_IFELSE` treats compile failure as the action-if-false branch (`lib/autoconf/general.m4:2995-3028`), so `zsh_cv_sys_sigsuspend=no` gets cached and `BROKEN_POSIX_SIGSUSPEND` ends up defined. `Src/signals.c:387-394` then compiles the racy `sigprocmask + pause()` fallback, and you get the hang.

## The decisive A/B

Same source (zsh-5.9), same compiler, same nixpkgs patches (including `ab4d62e`), same environment. Only autoconf changes:

| autoconf | sigsuspend test | `BROKEN_POSIX_SIGSUSPEND` |
|---|---|---|
| 2.72 (pre-#504506) | yes | not defined |
| 2.73 (current unstable) | no  | defined |

Single variable. Reproduction:
```bash
nix-prefetch-url --print-path mirror://sourceforge/zsh/zsh-5.9.tar.xz
mkdir -p /tmp/zsh && tar -C /tmp/zsh -xf <prefetched-path>
curl -sSL https://github.com/zsh-users/zsh/commit/ab4d62eb975a4c4c51dd35822665050e2ddc6918.patch \
  | (cd /tmp/zsh/zsh-5.9 && patch -p1)

# 2.72: sigsuspend test passes
nix shell "github:NixOS/nixpkgs/5b2c2d84341b2afb5647081c1386a80d7a8d8605#autoconf" \
          "github:NixOS/nixpkgs/5b2c2d84341b2afb5647081c1386a80d7a8d8605#m4" \
  -c bash -c 'cd /tmp/zsh/zsh-5.9 && autoreconf -fiv >/dev/null && \
              ./configure --disable-dynamic --without-tcsetpgrp 2>&1 | grep sigsuspend'

# 2.73: sigsuspend test fails to compile, cached as "no"
nix shell "github:NixOS/nixpkgs/nixpkgs-unstable#autoconf" \
          "github:NixOS/nixpkgs/nixpkgs-unstable#m4" \
  -c bash -c 'cd /tmp/zsh/zsh-5.9 && autoreconf -fiv >/dev/null && \
              ./configure --disable-dynamic --without-tcsetpgrp 2>&1 | grep sigsuspend'
```
Worth noting: nixpkgs already applies the upstream patch `ab4d62e` ("use 'int main()' in test C-codes in configure"), which fixed `main()` to `int main()` back in the clang-16 era. That patch left `void handler(sig) int sig;` untouched, presumably because clang 16's `-Wimplicit-int` only fired on `main`, not on K&R parameter declarations. C23 catches the second one too.

## What to do about it

The workaround I posted earlier (preset `zsh_cv_sys_sigsuspend=yes` so the cache check short-circuits before the test ever compiles) still works -- it doesn't matter what `-std=` autoconf picks if the cache is already populated. After rebuild `nm -u zsh` shows `_sigsuspend` and `BROKEN_POSIX_SIGSUSPEND` is `#undef`'d in `config.h`. So the immediate unblock holds; only the explanation was wrong.

For a proper nixpkgs fix, three options in increasing order of niceness:

1. Add `"zsh_cv_sys_sigsuspend=yes"` to the unconditional `configureFlags` in `pkgs/by-name/zs/zsh/package.nix`. The file already does this for several `zsh_cv_*` vars in the cross-compile branch (lines 105-114). This just hoists the right one out.
2. `postPatch` to substitute `void handler(sig)\n    int sig;` for `void handler(int sig)` in `configure.ac`, then let autoreconf regenerate.
3. Backport upstream commit `8dd271fd` (2024-09-14, "53081: remove old BeOS support code"), which removed the entire `BROKEN_POSIX_SIGSUSPEND` test in zsh master. Cleanest answer but won't ship until 5.10.

The same C23 question presumably applies to other `AC_RUN_IFELSE` tests in zsh and elsewhere that still use K&R declarations. A wider survey is probably worth doing.

Happy to send a PR for option 1 or 2 if maintainers prefer one over the other.
