From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Thu, 18 Jun 2026 18:46:37 +0000
Message-ID: <530494.c4745121323@nixpkgs.nixlore.dev>
In-Reply-To: <530494@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#issuecomment-4745121323
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, thank you for your help already, I really appreciate it :)
> 
> Yes, there is no way to skip building LLVM at the moment, but that's true, we could skip it entirely and rely on the LLVM dev packages on nixpkgs to build it. I am currently at trying to get everything up and running locally with the nix files. I think it will be the easiest to pass the llvm dir (where to find the libs and executables etc) as a flag to the build system. I will try a few things and probably modify the `build.zig` a bit to support this, and then tag you if I need some help. Thanks you lot for sure already!
> 
> Edit: I now remembered why it's impossible to use LLVM from `llvm.dev` on Nix: Zig. LLVM was built using `libstdc++`, which is incompatible with Zigs `libc++`. For this very reason, LLVM itself needs to be built using Zig as well, sadly.

Would it be enough to define an overrided version of LLVM with something like
```nix
llvm-libcxx = llvm.override {
  devExtraCmakeFlags = [
    (lib.cmakeBool "LLVM_ENABLE_LIBCXX" true)
  ];
};
```
in this case?  There are good reasons why building an instance of LLVM here isn't ideal.  One is that it has to be separately maintained, which is quite the challenge for a project this big.  Downstream of this, you lose lots of convenient Nix happenings like rebuilds when the LLVM package changes in some way or the ability to save space by combining different instances of the same package in the Nix store.  If it can't be avoided, then it can't be avoided, but it's definitely something to think about.
