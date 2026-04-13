From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 23.0.0-unstable-2026-04-05 -> 23.0.0-unstable-2026-04-19
Date: Mon, 13 Apr 2026 07:17:18 +0000
Message-ID: <509468.c4234519565@nixpkgs.nixlore.dev>
In-Reply-To: <509468@nixpkgs.nixlore.dev>
References: <509468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509468#issuecomment-4234519565
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a local bump to llvm-project@2c28158cb74a78226e95b8bc90c88154eb56a742 generated within the last hour I'm seeing:

```
/nix/store/n52jshgibnzas7b2yq32fdi6lw3hl473-clang-wrapper-21.1.2/bin/clang++ -D_GLIBCXX_USE_CXX11_ABI=1 -D_GNU_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/ll>
error: run-time type information was enabled in precompiled file '/build/llvm-src-23.0.0-git-2026-04-12/llvm/build/lib/Support/CMakeFiles/LLVMSupport.dir/cmake_pch.hxx.pch' but is currently disabled
1 error generated.
```

This is currently suspected to be rooted in the change to `llvm/cmake/modules/AddLLVM.cmake` in llvm/llvm-project@47eb8b43c99034119ca93f16179dc6003c68a20b, which your bump also includes. Do you see any failure here? (If you don't it's possible I have a downstream tweak. which is breaking it, but I thought I'd share in case we're both trying to fix the same problem).
