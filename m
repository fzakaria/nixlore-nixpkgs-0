From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: enable tlsdesc on i686, x86_64 linux
Date: Sun, 10 May 2026 01:20:49 +0000
Message-ID: <518519.rc3214134506@nixpkgs.nixlore.dev>
In-Reply-To: <518519.rc3214016391@nixpkgs.nixlore.dev>
References: <518519@nixpkgs.nixlore.dev> <518519.rc3214016391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518519#discussion_r3214134506
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -351,7 +351,18 @@ let
>          # TODO: clang on powerpcspe also needs a condition: https://github.com/llvm/llvm-project/issues/71356
>          # https://releases.llvm.org/18.1.6/tools/clang/docs/ReleaseNotes.html#loongarch-support
>          ((targetPlatform.isLoongArch64 && isClang) -> versionAtLeast ccVersion "18.1")
> -    ) "-mcmodel=${targetPlatform.gcc.cmodel}";
> +    ) "-mcmodel=${targetPlatform.gcc.cmodel}"
> +    # Enable TLSDESC. This needs to be supported by the libc and bintools.
> +    # See: https://maskray.me/blog/2021-02-14-all-about-thread-local-storage, https://maskray.me/blog/2024-01-23-riscv-tlsdesc-works
> +    # Aarch64 uses TLSDESC by default and the option is completely ignored (at least on LLVM).

Yeah I’m just checking whether GCC actually defaults to it.
