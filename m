From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: turn off executable stack
Date: Wed, 11 Mar 2026 19:12:06 +0000
Message-ID: <497678.c4041539861@nixpkgs.nixlore.dev>
In-Reply-To: <497678@nixpkgs.nixlore.dev>
References: <497678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497678#issuecomment-4041539861
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears this PR may not need to target staging.

I am surprised that changing libgcc (a dependency of glibc) does not trigger more rebuilds. I assume there is a flaw in my understanding somewhere.

As described in https://github.com/NixOS/nixpkgs/issues/495182, glibc does not allow loading of dynamic libraries with "executable stack".
With this patch applied I can build `nix build .#pkgsLLVM.sqlite`. Without this patch I can't.

It seems the proper way would be to replace libgcc as glibc dependency in pkgsLLVM.

Quoting "Nixpkgs Stdenv" matrix chat with @emilazy from 2026-03-07:

> **tnias**:
> I found out `pkgsLLVM.glibc` tries to use `libgcc` for unwinding.
> But shouldn't it be using `pkgsLLVM.llvmPackages.libunwind` with `doFakeLibgcc` instead?
> 
> (the libgcc stuff is currently broken and I'm trying to figure out how to best solve it; details in https://github.com/NixOS/nixpkgs/issues/495182)
> 
> **emily**:
> it should be using https://github.com/llvm/llvm-project/blob/main/llvm-libgcc/docs/LLVMLibgcc.rst really
> but yes, mixing `libgcc` in seems busted
