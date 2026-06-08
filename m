From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Mon, 08 Jun 2026 21:36:38 +0000
Message-ID: <528642.c4653768506@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4653768506
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `env.NIX_DEBUG = "1"` and the commit `nix-build test.nix |& grep march` matches nothing, without the commit would be:
```
checking whether the C compiler accepts -march=generic... no
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
```
It's checking `AX_CHECK_COMPILE_FLAG` and `-mcpu` added by https://github.com/autoconf-archive/autoconf-archive/blob/ce7e1be1c4b114ba5eb6dfa8b8253f5ca8522c65/m4/ax_gcc_archflag.m4#L243
