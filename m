From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Tue, 17 Nov 2026 19:41:48 +0000
Message-ID: <577286.c6958909509@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6958909509
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the update script and found that version 26.11.2 fails to build due to some wasm linking issue. We probably need to set the following just like upstream does:
```
env = {
  # ...
  CC_wasm32_unknown_unknown = lib.getExe llvmPackages.clang-unwrapped;
  AR_wasm32_unknown_unknown = lib.getExe' llvmPackages.bintools-unwrapped "llvm-ar";
};
```

I've also tested this with a llvmPackages stdenv, but that probably isn't necessary. Anyways, it might make sense to include this update since it obviously requires some changes in the package.
