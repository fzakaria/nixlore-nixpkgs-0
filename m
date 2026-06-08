From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Mon, 08 Jun 2026 14:45:10 +0000
Message-ID: <528642.c4650179041@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4650179041
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default value of `ax_gcc_arch` when passing nothing to `--with-gcc-arch` will be `yes`: https://github.com/autoconf-archive/autoconf-archive/blob/ce7e1be1c4b114ba5eb6dfa8b8253f5ca8522c65/m4/ax_gcc_archflag.m4#L77 https://www.gnu.org/software/autoconf/manual/autoconf-2.73/html_node/External-Software.html#index-AC_005fARG_005fWITH-1
Then convert to empty string before starts guessing the CPUID of host when not cross-compile: https://github.com/autoconf-archive/autoconf-archive/blob/ce7e1be1c4b114ba5eb6dfa8b8253f5ca8522c65/m4/ax_gcc_archflag.m4#L87-L89
If it remains empty string after guessing, or is cross-compiling, or passing `no` to `--with-gcc-arch`, `AX_CHECK_COMPILE_FLAG` will be skipped: https://github.com/autoconf-archive/autoconf-archive/blob/ce7e1be1c4b114ba5eb6dfa8b8253f5ca8522c65/m4/ax_gcc_archflag.m4#L235

So on native compile, `--with-gcc-arch` without value will break reproducible.
