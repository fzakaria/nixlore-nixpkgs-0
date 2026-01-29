From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `kernelModuleMakeFlags` breaks use of `NIX_CFLAGS_COMPILE`
Date: Thu, 29 Jan 2026 09:03:19 +0000
Message-ID: <484935.c3816382359@nixpkgs.nixlore.dev>
In-Reply-To: <484935@nixpkgs.nixlore.dev>
References: <484935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484935#issuecomment-3816382359
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may have weird consequences for more complicated builds that would include a C++ compiler, as CXX comes from the -wrapped compiler still 

For consistency, we should set CXX to the unwrapped compiler as well. I think I didn't do this, because Linux doesn't use it. But at that point I didn't think about weird out-of-tree modules... From my perspective, the compiler for the target architecture should be unwrapped, because what Linux does is sufficiently advanced that we should not try to interfere. (Tiny caveat here: This applies to compiling the kernel. It doesn't really apply to compiling any userspace components for the target, but the Linux kernel build system doesn't make this distinction, AFAIK.)

I also wonder whether there is any usecase for `NIX_CFLAGS_COMPILE` for kernel compilation besides disabling warnings.

> I'm pretty sure replacing CC in that way is likely a breakage in our "contract" of how the compilers are used withing Nixpkgs. Though I don't truly know what the stance here would be.

I'm happy to change this to something more in line with what the rest of nixpkgs does. The current setup is the result of making the kernel build with LLVM and LTO (also thanks to @RossComputerGuy and @alyssais for having carried this over the finishing line!).
