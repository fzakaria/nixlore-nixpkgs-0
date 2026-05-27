From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seatd: fix broken sd notify
Date: Wed, 27 May 2026 09:03:03 +0000
Message-ID: <524699.rc3309718783@nixpkgs.nixlore.dev>
In-Reply-To: <524699.patch.09384d7270ee@nixpkgs.nixlore.dev>
References: <524699@nixpkgs.nixlore.dev> <524699.patch.09384d7270ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524699#discussion_r3309718783
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/sdnotify-wrapper/sdnotify-wrapper.c b/pkgs/development/skaware-packages/sdnotify-wrapper/sdnotify-wrapper.c
> @@ -0,0 +1,174 @@
> [...]
> +#include <sys/socket.h>
> +#include <sys/un.h>
> +
> +#include <skalibs/uint64.h>
> +#include <skalibs/types.h>
> +#include <skalibs/bytestr.h>
> +#include <skalibs/sgetopt.h>
> +#include <skalibs/strerr2.h>

This doesn't compile any more.
```suggestion
#include <skalibs/strerr.h>
```
(and note the change in the commit message.)
