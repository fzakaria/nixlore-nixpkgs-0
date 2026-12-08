From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc (armv7l cross)
Date: Tue, 08 Dec 2026 16:33:03 +0000
Message-ID: <466116.c7523636852@nixpkgs.nixlore.dev>
In-Reply-To: <466116@nixpkgs.nixlore.dev>
References: <466116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466116#issuecomment-7523636852
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.14.2 now supports LLVM 22/23, according to https://downloads.haskell.org/~ghc/9.14.2/docs/users_guide/9.14.2-notes.html

```
Bumped the maximum supported LLVM version to 23. The LLVM backend now supports LLVM 13 to 23 ([#27764](https://gitlab.haskell.org/ghc/ghc/issues/27764))
```

- LLVM version is set in `pkgs/top-level/haskell-packages.nix` - https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/haskell-packages.nix#L50-L61
- llvm patches stored in `pkgs/development/compilers/ghc/common-llvm-patches.nix`

It's not quite clear to me what needs to be bumped / back ported. Leaving some notes for my future self or anyone else willing to tackle this.
