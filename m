From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Tue, 18 Aug 2026 01:52:17 +0000
Message-ID: <539430.rc3800321211@nixpkgs.nixlore.dev>
In-Reply-To: <539430.patch.6f54860cdc59@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev> <539430.patch.6f54860cdc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#discussion_r3800321211
X-GitHub-Login: Ericson2314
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

Can we use `stdenv.hostPlatform.extensions.sharedLibrary` to deduplicate this a bit?
