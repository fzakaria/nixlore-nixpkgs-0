From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.pkgsLLVM.llvmPackages.libunwind`
Date: Wed, 06 Aug 2025 12:28:46 +0000
Message-ID: <431439.c3159967392@nixpkgs.nixlore.dev>
In-Reply-To: <431439@nixpkgs.nixlore.dev>
References: <431439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431439#issuecomment-3159967392
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unrelated but `pkgsLLVM.pkgsStatic.stdenv.hostPlatform.useLLVM` (not `pkgsStatic.pkgsLLVM...`) is `false`.

IIRC you can't chain those.  If you want a custom package set like that, you should construct it yourself:
```
nix-repl> (import <nixpkgs> { crossSystem = { config = "x86_64-unknown-linux-musl"; isStatic = true; useLLVM = true;}; }).stdenv.hostPlatform.useLLVM
true
```
