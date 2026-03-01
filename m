From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Sun, 01 Mar 2026 20:47:45 +0000
Message-ID: <481765.c3980997676@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-3980997676
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking, @trofi, I think this could be related to a change in gnulib announced in the [`NEWS` file](https://cgit.git.savannah.gnu.org/cgit/gnulib.git/tree/NEWS?h=stable-202601):
> 2024-08-14  verror	The include file is changed from "verror.h" to <error.h>

Unfortunately I run into a different issue when trying to build `man-db` and cannot reproduce the issue you are reporting. Mind trying the following for me in `man-db`'s `postPatch` phase please:
```
    # As per 2024-08-14 gnulib's include file is changed from "verror.h" to <error.h>
    substituteInPlace lib/fatal.c \
      --replace-fail '#include "verror.h"' '#include <error.h>'
```
