From: "TroyKomodo" <TroyKomodo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_22: CompilerRT-nolibc requires sys/auxv.h on linux_aarch64
Date: Sat, 28 Feb 2026 11:08:44 +0000
Message-ID: <495155.c3977012765@nixpkgs.nixlore.dev>
In-Reply-To: <495155@nixpkgs.nixlore.dev>
References: <495155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495155#issuecomment-3977012765
X-GitHub-Login: TroyKomodo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following overlay fixes the issue for me.
```nix
(final: prev: {
  llvmPackages_22 = prev.llvmPackages_22 // {
    compiler-rt-no-libc = prev.llvmPackages_22.compiler-rt-no-libc.overrideAttrs (old: {
      patches = (old.patches or []) ++ [
        (prev.fetchpatch {
          url = "https://github.com/llvm/llvm-project/commit/7b820b28353e788603e56698035db42bb3327713.patch";
          hash = "sha256-sBOkvrECfOHAUQ2JewQyTQ7QbSH1ZzsenUBgfqVa7Bc=";
          revert = true;
          stripLen = 1;
        })
      ];
    });
  };
})
```
