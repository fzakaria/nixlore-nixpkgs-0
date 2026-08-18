From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Tue, 18 Aug 2026 02:24:23 +0000
Message-ID: <539430.rc3800453869@nixpkgs.nixlore.dev>
In-Reply-To: <539430.rc3800321211@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev> <539430.rc3800321211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#discussion_r3800453869
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -291,11 +292,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          ln -s $out/lib/*/libclang_rt.atomic_dynamic-*.dll $out/bin/
> +        ''
> +      else
> +        ''
> +          ln -s $out/lib/*/libclang_rt.atomic-*.so $out/lib/libatomic.so
> +          # create a link with the original soname as well, so it's found at runtime
> +          ln -s $out/lib/*/libclang_rt.atomic-*.so $out/lib/
> +        ''

Yep. `stdenv.hostPlatform.extensions.sharedLibrary` is the right abstraction for the runtime suffix. I'll factor the common filename construction through it while keeping MinGW’s `_dynamic` stem, `.dll.a` import library, and `$out/bin` placement explicit. Sound good?

(Getting late here, but will refactor this in the morning if that sounds good)
