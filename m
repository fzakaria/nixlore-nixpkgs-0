From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt (x86_64-windows)
Date: Sun, 20 Sep 2026 20:52:47 +0000
Message-ID: <478659.c5752584892@nixpkgs.nixlore.dev>
In-Reply-To: <478659@nixpkgs.nixlore.dev>
References: <478659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478659#issuecomment-5752584892
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so the current issue with the cmake clang target triple build failure is fixed upstream in this commit. The bug in question being that the compiler-rt cmake code checks the `CMAKE_XXX_SIMULATE_ID` variable instead of `CMAKE_XXX_COMPILER_FRONTEND_VARIANT`. The former corresponds to ABI compatibility while the latter corresponds to the compiler command line interface.

https://github.com/llvm/llvm-project/commit/77b7183542f7f6b3b47a271324c2ac93feb8f811

If you build from `llvmPackages_23` or later this is fixed but the underlying include is still failing to be found.
