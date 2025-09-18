From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: use same LLVM version for bootstrap and override
Date: Thu, 18 Sep 2025 16:52:32 +0000
Message-ID: <443943.c3308538853@nixpkgs.nixlore.dev>
In-Reply-To: <443943@nixpkgs.nixlore.dev>
References: <443943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443943#issuecomment-3308538853
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a thing where we’re expecting output from the Nixpkgs LLVM version to be compatible with the ROCm LLVM, right? Is there a way we can avoid that coupling, by using the ROCm LLVM for things that need to be compatible with the ROCm LLVM? It’s not totally clear to me where the mismatch is coming from here.

Some ROCm packages are tightly coupled to the ROCm LLVM and link to it. Because I turned on LTO for libllvm + clang to save on CK rebuild time we can't build the ROCm LLVM on top of an LLVM that's newer than it or it will produce bitcode that the ROCm LLVM used to compile rocm-device-libs won't understand.

rocm-device-libs produces offload-arch targeting bitcode so it definitely both needs to understand how to link libllvm and be using the ROCm toolchain.

I suppose it *might* be more principled to make this a two stage bootstrap? (entirely boring stdenv, probably gcc) -> rocmLlvmPackages_boot without LTO -> rocmLlvmPackages with LTO, which is guaranteed to understand its own libllvm.
but I definitely don't want to try to do that until llvmPackages being a makeScopeWithSplicing lands, it would be hard to do without it.
