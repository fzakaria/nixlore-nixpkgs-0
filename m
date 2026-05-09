From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: enable tlsdesc on i686, x86_64 linux
Date: Sat, 09 May 2026 23:16:50 +0000
Message-ID: <518519.rc3214027770@nixpkgs.nixlore.dev>
In-Reply-To: <518519.rc3214016391@nixpkgs.nixlore.dev>
References: <518519@nixpkgs.nixlore.dev> <518519.rc3214016391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518519#discussion_r3214027770
X-GitHub-Login: xokdvium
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

Judging from briefly skimming the code, it does seem to respect the option, but MaskRay notes that the non-tlsdesc way of doing things is just generally broken:

https://github.com/llvm/llvm-project/commit/36b4a9ccd9f7e04010476e6b2a311f2052a4ac20

> AArch64 toolchains seem to support TLSDESC from the beginning, and the
general dynamic model has poor support. Nobody seems to use the option
-mtls-dialect= at all, so we don't bother with it.
There also seems very little interest in AArch32's TLSDESC support.
