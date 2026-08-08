From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Sat, 08 Aug 2026 22:00:22 +0000
Message-ID: <539430.c5228396601@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5228396601
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks—you were right. Omitting the DSO globally was not safe because separate PE modules could otherwise have separate lock tables.

I’ve reworked and force-pushed the patch so the exception is limited to `compiler-rt-no-libc`. The bootstrap stage keeps atomics in `builtins.a` without pthreads; the final MinGW runtime restores the shared atomic DLL, uses compiler-rt’s libc-independent locks, and excludes the atomic routines from `builtins.a`.

On x86_64-linux I rebuilt both `pkgsCross.ucrtAarch64.llvmPackages.compiler-rt` and `pkgsCross.ucrtAarch64.stdenv.cc`. I also linked a non-lock-free atomic operation with plain `-latomic`; the resulting ARM64 PE imports `__atomic_load` from `libclang_rt.atomic_dynamic-aarch64.dll`.

I had intended to run it on my own Windows-on-ARM VM, but that VM is currently inoperative while I troubleshoot it. @greg-hellings, if your offer still stands, I’d appreciate using your ARM64 Windows machine for a runtime test—ideally including an EXE/DLL cross-module stress test—before I take the PR out of draft. I can provide a self-contained test bundle.
