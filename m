From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Mon, 08 Jun 2026 21:03:02 +0000
Message-ID: <528642.c4653523154@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4653523154
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `grep skylake Makefile` in the `preBuild` phase of `test.nix`
With commit 3168b1d724e3dbb4d30cf4a45dec1cff558bc866:
```
CFLAGS = -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -march=skylake -fexceptions
```
without it would match nothing.
