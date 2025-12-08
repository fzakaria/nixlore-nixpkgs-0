From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: set gl_cv_clean_version_stddef=yes on cygwin
Date: Mon, 08 Dec 2025 13:32:10 +0000
Message-ID: <468206.c3626967530@nixpkgs.nixlore.dev>
In-Reply-To: <468206@nixpkgs.nixlore.dev>
References: <468206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468206#issuecomment-3626967530
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here is the failure in `gnugrep` configure:
```
configure:21635: checking for clean definition of __STDC_VERSION_STDDEF_H__
configure:21652: x86_64-pc-cygwin-gcc -std=gnu23 -E  conftest.c
conftest.c:148:20: warning: undefining "__STDC_VERSION_STDDEF_H__"
  148 |             #undef __STDC_VERSION_STDDEF_H__
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~
conftest.c:151:15: error: #error "<time.h> defines __STDC_VERSION_STDDEF_H__"
  151 |             # error "<time.h> defines __STDC_VERSION_STDDEF_H__"
      |               ^~~~~
configure:21652: $? = 1
configure: failed program was:
| /* confdefs.h */
[...]
| /* end confdefs.h.  */
| /* https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870 */
|             #include <stddef.h>
|             #undef __STDC_VERSION_STDDEF_H__
|             #include <time.h>
|             #ifdef __STDC_VERSION_STDDEF_H__
|             # error "<time.h> defines __STDC_VERSION_STDDEF_H__"
|             #endif
|
configure:21662: result: no
```
Edit: actually this happens on linux as well.  I guess the stddef wrapper just doesn't work on cygwin.  Investigating that now.
