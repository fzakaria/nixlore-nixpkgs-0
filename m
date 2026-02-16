From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: fix pdflatex segfault
Date: Mon, 16 Feb 2026 09:51:16 +0000
Message-ID: <489104.rc2811550890@nixpkgs.nixlore.dev>
In-Reply-To: <489104.rc2790588561@nixpkgs.nixlore.dev>
References: <489104@nixpkgs.nixlore.dev> <489104.rc2790588561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489104#discussion_r2811550890
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix

Hi, @xdadrm, NickCao was meant to say the previous condition (!stdenv.hostPlatform.isx86) does not match exactly the condition when the platform use unsigned char by default. Here is a list of platform specified char style answered by chatgpt:
```
x86/x86-64 = signed
ARM / AArch64 = unsigned
PowerPC (all) = unsigned
RISC-V = unsigned (GCC), signed in some older Clang builds
LoongArch = signed
MIPS = toolchain-dependent but usually unsigned
```
I use global compile flag "-fsigned-char" in the hope that we make no assumptions on the platform's cpu architecture. However, this breake pdflatex/xelatex when we try to compile something. By using the inverse flag "-funsignged-char" and call c4p with extra "--chars-are-unsigned" we can avoid this breakage.
Miktex builds and works well on both x86_64-linux and aarch64-linux.

@xdadrm can you recheck this pr and approve for it (NIckCao will merge this pr with one more approval).
If you have worry on the current solution, I can switch back to the previous postPatch with an exact condition that address the platform specified char style problem.
