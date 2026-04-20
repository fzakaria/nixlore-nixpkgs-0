From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gss: fix Darwin build by pinning autoconf269
Date: Mon, 20 Apr 2026 12:22:13 +0000
Message-ID: <511361.c4280655038@nixpkgs.nixlore.dev>
In-Reply-To: <511361@nixpkgs.nixlore.dev>
References: <511361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511361#issuecomment-4280655038
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried `fe70be6` + plain `autoconf` + `CFLAGS=-std=gnu17`. Configure correctly reports `C23... unsupported` / `C11... none needed` and builds with `-std=gnu17`, but it still dies at the same `stdint.h:89` line

Digging into the configure log, the substitution breaks before any compilation. With autoconf 2.72, `gt_TYPE_WINT_T` gets expanded twice (from `gl_INIT` and `libgl_INIT`)

The second expansion prints `checking for wint_t... yes`, but silently skips the `whether wint_t is large enough` sub-check, which is the branch that calls `AC_SUBST([GNULIBHEADERS_OVERRIDE_WINT_T])`

So for `lib/gl/` (the subdir that fails), the var is never set, and sed rewrites `@GNULIBHEADERS_OVERRIDE_WINT_T@` to the empty string. With autoconf 2.69 both expansions run the sub-check and the `AC_SUBST` fires, so `CFLAGS` can't reach this
