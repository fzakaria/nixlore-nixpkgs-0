From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.pkgsLLVM.llvmPackages.libunwind`
Date: Sun, 07 Sep 2025 16:42:34 +0000
Message-ID: <431439.c3263896808@nixpkgs.nixlore.dev>
In-Reply-To: <431439@nixpkgs.nixlore.dev>
References: <431439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431439#issuecomment-3263896808
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unrelated but `pkgsLLVM.pkgsStatic.stdenv.hostPlatform.useLLVM` (not `pkgsStatic.pkgsLLVM...`) is `false`.
>
> IIRC you can't chain those. If you want a custom package set like that, you should construct it yourself:
>
> ```
> nix-repl> (import <nixpkgs> { crossSystem = { config = "x86_64-unknown-linux-musl"; isStatic = true; useLLVM = true;}; }).stdenv.hostPlatform.useLLVM
> true
> ```
That's identical to `pkgsStatic.pkgsLLVM`:
```console
$ nix repl --impure nixpkgs#pkgs
nix-repl> (import <nixpkgs> { crossSystem = { config = "x86_64-unknown-linux-musl"; isStatic = true; useLLVM = true;}; }).stdenv == pkgs.pkgsStatic.pkgsLLVM.stdenv
true
```
I'm still not sure why the chaining only works in one direction, but not the other. Maybe `pkgsStatic` needs `crossSystem = stdenv.hostPlatform // ...`?

https://github.com/NixOS/nixpkgs/blob/0b9193275da059de5d836db9aa69bf452bc8ca51/pkgs/top-level/variants.nix#L26-L40
https://github.com/NixOS/nixpkgs/blob/0b9193275da059de5d836db9aa69bf452bc8ca51/pkgs/top-level/stage.nix#L310-L331

Edit: #434755
