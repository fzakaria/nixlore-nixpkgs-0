From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `kernelModuleMakeFlags` breaks use of `NIX_CFLAGS_COMPILE`
Date: Thu, 29 Jan 2026 16:44:54 +0000
Message-ID: <484935.c3818914302@nixpkgs.nixlore.dev>
In-Reply-To: <484935@nixpkgs.nixlore.dev>
References: <484935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484935#issuecomment-3818914302
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now looked, since it would help clean up a $WORK related thing.

`KBUILD_CFLAGS` can't come from the environment, as [they are set by the entrypoint Makefile](https://github.com/torvalds/linux/blob/8dfce8991b95d8625d0a1d2896e42f93b9d7f68d/Makefile#L586) (which is sourced by `.../lib/modules/.../build/Makefile`).

Setting `KBUILD_CFLAGS` in `makeFlags` overrides it entirely, [losing the expected values](https://github.com/torvalds/linux/blob/8dfce8991b95d8625d0a1d2896e42f93b9d7f68d/Makefile#L587).

It looks like the expectation is that `KBUILD_CFLAGS` would really be for internal use only, as in internal to the consumers of the build system too (the out of tree modules).

Though thankfully, documented in [`Documentation/kbuild/kbuild.rst`](https://origin.kernel.org/doc/html/v6.18/kbuild/kbuild.html), the `KCFLAGS` and accessory flags is the affordance the kernel gives us here.
