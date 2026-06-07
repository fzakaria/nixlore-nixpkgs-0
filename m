From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Sun, 07 Jun 2026 17:28:37 +0000
Message-ID: <528642.c4643402505@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4643402505
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not setting `--with-gcc-arch` will cause autoconf macro `AX_GCC_ARCHFLAG` (which include by many repos: https://github.com/search?q=path%3Aax_gcc_archflag.m4&type=code) guessing `-march` and `-mtune` based on CPUID: https://github.com/autoconf-archive/autoconf-archive/blob/ce7e1be1c4b114ba5eb6dfa8b8253f5ca8522c65/m4/ax_gcc_archflag.m4#L90 https://www.gnu.org/software/autoconf/manual/autoconf-2.68/html_node/Canonicalizing.html https://www.gnu.org/software/autoconf-archive/ax_gcc_x86_cpuid.html, leading to un-reproducible builds.
`libffi` 1fb3110b84f5c016c87ae91e5d129bc688d77d94 #907
`isl` #118870 #106587
