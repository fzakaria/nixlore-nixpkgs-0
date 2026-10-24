From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Sat, 24 Oct 2026 19:06:15 +0000
Message-ID: <572133.c6388324083@nixpkgs.nixlore.dev>
In-Reply-To: <572133@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#issuecomment-6388324083
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy for this work to be done. Thankyou for pushing it, we've been wanting to get Microkit into some distro repos for a while.

> Also, I've added a patch for the QEMU PLIC fix from the master branch

Please don't apply additional fixes from the version number done upstream. It makes the version inconsistent and means that the same SDK version can work for some people and not others. If you need it, wait a week, there will be a 2.3.2 release soon.

> it builds the complete SDK with a single host LLVM toolchain. I’m not very familiar with seL4, so I’d like to hear other opinions on this. That said, this approach feels cleaner to me.

Whilst LLVM should work, it is not the primary toolchain that seL4 uses (nor that historically binary verification was attempted with). It feels wrong to me to choose it as the default here, contrary to upstream (hi I'm one of the upstream maintainers). We support it because it's useful sometimes, but we don't test Microkit in CI with it and historically (as late as this year) it had issues that caused seL4 to sometimes not boot on x86.

Also, I thought nixpkgs emitted many warnings about cross-compiling with clang? We have a few hacks in our flake.nix in a few downstream projects to work around it (courtesy of wucke13).

As an additional note, which probably can be ignored, but in theory once the current work updating the binary verification toolchain to work for Riscv64 is complete, we'd like to use the ELF files in the SDK which have undergone said verification. But that's probably a while away.
