From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Thu, 23 Jul 2026 02:27:11 +0000
Message-ID: <542722.c5053641977@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5053641977
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this code in the new Makefile (I just merged ECP5/revD support, that changes the Makefile as well):

```
GIT_REV_SHORT  ?= $(shell git log -1 --abbrev=8 --pretty=%h HEAD .)
$(if $(GIT_REV_SHORT),,$(error Failed to determine git revision))
GIT_TREE_DIRTY := $(shell git diff --quiet HEAD -- . 2>/dev/null ; echo $$?)
VERSION_H_RULE := $(shell \
	echo  >.version.h "#define GIT_REVISION \"git $(GIT_REV_SHORT)$(GIT_TREE_DIRTY)\"" && \
	echo >>.version.h "#define GIT_IS_DIRTY $(GIT_TREE_DIRTY)" && \
	if ! diff -q .version.h version.h 2>/dev/null ; then mv .version.h version.h; else rm -f .version.h; fi \
)
```

This is most likely the cause for any reproducibility issues.
