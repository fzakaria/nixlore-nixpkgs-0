From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: set gl_cv_clean_version_stddef=yes on cygwin
Date: Mon, 08 Dec 2025 15:21:41 +0000
Message-ID: <468206.c3627450360@nixpkgs.nixlore.dev>
In-Reply-To: <468206@nixpkgs.nixlore.dev>
References: <468206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468206#issuecomment-3627450360
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870
```
In file included from /nix/store/06rxvqbpl4hzc5fnpjz8507raldygnbh-x86_64-pc-cygwin-gcc-14.3.0/x86_64-pc-cygwin/sys-include/sys/reent.h:16,
                 from /nix/store/06rxvqbpl4hzc5fnpjz8507raldygnbh-x86_64-pc-cygwin-gcc-14.3.0/x86_64-pc-cygwin/sys-include/stdio.h:60,
                 from ./stdio.h:55,
                 from argmatch.h:32,
                 from argmatch.c:25:
/nix/store/06rxvqbpl4hzc5fnpjz8507raldygnbh-x86_64-pc-cygwin-gcc-14.3.0/x86_64-pc-cygwin/sys-include/sys/_types.h:167:5: error: unknown type name ‘wint_t’
  167 |     wint_t __wch;
      |     ^~~~~~
```
I guess what happens is that the gnulib stddef.h wrapper disables `__need_wint_t`  This happens on linux as well, so that if you add this to the end of a file:
```
#define __need_wint_t
#include <stddef.h>
wint_t foo;
```
The definition can't be found.  The compile error above is because on cygwin `sys/_types.h` does something like this.

So I guess the <time.h> test was not a great way of detecting the original bug.  It's actually been removed in latest gnulib in preparation for GCC 15, however it's been replaced with a check for GCC 13 or 14, so it wouldn't help here.
